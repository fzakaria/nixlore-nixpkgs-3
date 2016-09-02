From: "tokengeek" <tokengeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: brightbox-image: Change to use makeBinPath breaks evaluation
Date: Fri, 02 Sep 2016 09:49:34 +0000
Message-ID: <18208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18208
X-GitHub-Login: tokengeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The change to use `makeBinPath` at 74a3a2c broke evaluation of  `config.system.build.brightboxImage`

The expression was changed to reference `stdenv` but that is undefined.

It evaluates and builds with the following change?

``` diff
diff --git a/nixos/modules/virtualisation/brightbox-image.nix b/nixos/modules/virtualisation/brightbox-image.nix
index 760a710..ab49d88 100644
--- a/nixos/modules/virtualisation/brightbox-image.nix
+++ b/nixos/modules/virtualisation/brightbox-image.nix
@@ -20,7 +20,7 @@ in

           postVM =
             ''
-              PATH=$PATH:${stdenv.lib.makeBinPath [ pkgs.gnutar pkgs.gzip ]}
+              PATH=$PATH:${lib.makeBinPath [ pkgs.gnutar pkgs.gzip ]}
               pushd $out
               ${pkgs.qemu_kvm}/bin/qemu-img convert -c -O qcow2 $diskImageBase nixos.qcow2
               rm $diskImageBase
```

What I'm not sure about is if this is all that is required or if there is anything more before I submit a PR.
### Steps to reproduce

``` shell
# in local nixpkgs checkout...
$ git co 74a3a2cd7e409062ad3efa61e84d366a8f67c853
$ NIXOS_CONFIG=/home/paul/nixpkgs/nixos/modules/virtualisation/brightbox-config.nix nix-build /home/paul/nixpkgs/nixos/ -A config.system.build.brightboxImage --argstr system x86_64-linux --show-trace --dry-run
error: while evaluating the attribute ‘postVM’ of the derivation ‘brightbox-image’ at /home/paul/nixpkgs/pkgs/build-support/trivial-builders.nix:10:14:
undefined variable ‘stdenv’ at /nix/store/aplpicmsrnbkjl68jwjh96j9a09kbc4a-modules/virtualisation/brightbox-image.nix:23:28
```
## Technical details
- System: 16.09.git.465c5ec (Flounder)
- Nix version: nix-env (Nix) 1.11.3
- Nixpkgs version: 16.09.git.465c5ec (local git checkout with patches)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18208
