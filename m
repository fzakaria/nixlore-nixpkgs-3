From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: atom-beta: broken build of 1.29.0-beta
Date: Tue, 26 Jun 2018 16:21:42 +0000
Message-ID: <42618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42618
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The lines

      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
        $out/share/atom/resources/app.asar.unpacked/node_modules/symbols-view/vendor/ctags-linux

seem to be the problem. They were added recently (#41811). 

cc @Gerschtli, as the author of the PR added those lines.

### Steps to reproduce

Try to build atom-1.29.1 on current master

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.17.0, NixOS, 18.09pre143771.a8c71037e04 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos"`
 - channels(synthetica): `"nixos-18.03pre119110.2ddcdcce26"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42618
