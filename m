From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kernel: fix cross compilation
Date: Mon, 15 Jan 2018 03:41:29 +0000
Message-ID: <33813.c357575813@nixpkgs.nixlore.dev>
In-Reply-To: <33813@nixpkgs.nixlore.dev>
References: <33813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33813#issuecomment-357575813
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased locally (you need to pay attention to https://github.com/NixOS/nixpkgs/pull/33057/commits/b1ca8517ee54b89c24c77af3b9408066cee57d74 ) but then I get
```
@[nix-shell:~/nixops]$ nixops deploy -d 828db7f5-f9a1-11e7-a652-309c233b770e --show-trace
error: while evaluating anonymous function at /home/teto/nixpkgs/lib/options.nix:116:41, called from /home/teto/nixpkgs/lib/attrsets.nix:199:52:
while evaluating ‘scrubOptionValue’ at /home/teto/nixpkgs/lib/options.nix:112:22, called from /home/teto/nixpkgs/lib/options.nix:116:44:
while evaluating ‘isDerivation’ at /home/teto/nixpkgs/lib/attrsets.nix:295:18, called from /home/teto/nixpkgs/lib/options.nix:113:8:
while evaluating the attribute ‘baseImage’ at /home/teto/nixpkgs/lib/attrsets.nix:199:44:
while evaluating anonymous function at /home/teto/nixpkgs/lib/modules.nix:75:45, called from /home/teto/nixpkgs/lib/attrsets.nix:199:52:
while evaluating the attribute ‘value’ at /home/teto/nixpkgs/lib/modules.nix:312:9:
while evaluating the option `deployment.libvirtd.baseImage':
while evaluating the attribute ‘mergedValue’ at /home/teto/nixpkgs/lib/modules.nix:339:5:
while evaluating anonymous function at /home/teto/nixpkgs/lib/modules.nix:339:32, called from /home/teto/nixpkgs/lib/modules.nix:339:19:
while evaluating ‘check’ at /home/teto/nixpkgs/lib/types.nix:318:15, called from /home/teto/nixpkgs/lib/modules.nix:340:10:
while evaluating ‘check’ at /home/teto/nixpkgs/lib/types.nix:230:15, called from /home/teto/nixpkgs/lib/types.nix:318:31:
while evaluating the attribute ‘args’ of the derivation ‘libvirtd-ssh-image’ at /home/teto/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:148:11:
while evaluating the attribute ‘text’ of the derivation ‘vm-run’ at /home/teto/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:148:11:
while evaluating the attribute ‘outPath’ at /home/teto/nixpkgs/lib/customisation.nix:155:7:
while evaluating the attribute ‘configurePhase’ of the derivation ‘linux-4.9.76’ at /home/teto/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:148:11:
while evaluating the attribute ‘arch’ of the derivation ‘linux-config-4.9.76’ at /home/teto/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:148:11:
attribute ‘platform’ missing, at /home/teto/nixpkgs/pkgs/os-specific/linux/kernel/generic.nix:75:12
```
which is strange since in repl, hostPlatform.platform does exist.

EDIT: nevermind, I had a freaking override in my overlays with a random platform.
