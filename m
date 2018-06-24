From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error description is printed 3 times during nixos-rebuild
Date: Sun, 24 Jun 2018 18:03:13 +0000
Message-ID: <16453.c399775318@nixpkgs.nixlore.dev>
In-Reply-To: <16453@nixpkgs.nixlore.dev>
References: <16453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16453#issuecomment-399775318
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still exists. However I'm now an avid user of `--fast` argument, which doesn't have this issue

```
$ nixos-rebuild -I nixos-config=/home/danbst/power-profile/machines/station.nix switch
error: undefined variable 'reditrc' at /home/danbst/power-profile/profiles/base.nix:100:20
(use '--show-trace' to show detailed location information)
building Nix...
error: undefined variable 'reditrc' at /home/danbst/power-profile/profiles/base.nix:100:20
(use '--show-trace' to show detailed location information)
building the system configuration...
error: undefined variable 'reditrc' at /home/danbst/power-profile/profiles/base.nix:100:20
(use '--show-trace' to show detailed location information)

$ nixos-rebuild -I nixos-config=/home/danbst/power-profile/machines/station.nix switch --fast
building the system configuration...
error: while evaluating the attribute 'config.system.build.toplevel' at /nix/store/1dn94281mb4c64z6bccaw9v6wc8s7ipi-nixpkgs-patched/nixos/lib/eval-config.nix:53:5:
while evaluating the attribute 'config' at /nix/store/1dn94281mb4c64z6bccaw9v6wc8s7ipi-nixpkgs-patched/lib/modules.nix:87:25:
while evaluating 'yieldConfig' at /nix/store/1dn94281mb4c64z6bccaw9v6wc8s7ipi-nixpkgs-patched/lib/modules.nix:74:29, called from /nix/store/1dn94281mb4c64z6bccaw9v6wc8s7ipi-nixpkgs-patched/lib/modules.nix:73:16:
while evaluating 'mergeModules' at /nix/store/1dn94281mb4c64z6bccaw9v6wc8s7ipi-nixpkgs-patched/lib/modules.nix:190:26, called from /nix/store/1dn94281mb4c64z6bccaw9v6wc8s7ipi-nixpkgs-patched/lib/modules.nix:64:17:
while evaluating 'mergeModules'' at /nix/store/1dn94281mb4c64z6bccaw9v6wc8s7ipi-nixpkgs-patched/lib/modules.nix:194:36, called from /nix/store/1dn94281mb4c64z6bccaw9v6wc8s7ipi-nixpkgs-patched/lib/modules.nix:191:5:
while evaluating 'concatMap' at /nix/store/1dn94281mb4c64z6bccaw9v6wc8s7ipi-nixpkgs-patched/lib/lists.nix:104:18, called from /nix/store/1dn94281mb4c64z6bccaw9v6wc8s7ipi-nixpkgs-patched/lib/modules.nix:230:9:
while evaluating 'reverseList' at /nix/store/1dn94281mb4c64z6bccaw9v6wc8s7ipi-nixpkgs-patched/lib/lists.nix:281:17, called from /nix/store/1dn94281mb4c64z6bccaw9v6wc8s7ipi-nixpkgs-patched/lib/modules.nix:64:38:
while evaluating 'filterModules' at /nix/store/1dn94281mb4c64z6bccaw9v6wc8s7ipi-nixpkgs-patched/lib/modules.nix:93:31, called from /nix/store/1dn94281mb4c64z6bccaw9v6wc8s7ipi-nixpkgs-patched/lib/modules.nix:64:51:
while evaluating 'closeModules' at /nix/store/1dn94281mb4c64z6bccaw9v6wc8s7ipi-nixpkgs-patched/lib/modules.nix:101:27, called from /nix/store/1dn94281mb4c64z6bccaw9v6wc8s7ipi-nixpkgs-patched/lib/modules.nix:62:16:
while evaluating anonymous function at /nix/store/1dn94281mb4c64z6bccaw9v6wc8s7ipi-nixpkgs-patched/lib/lists.nix:96:29, called from undefined position:
while evaluating anonymous function at /nix/store/1dn94281mb4c64z6bccaw9v6wc8s7ipi-nixpkgs-patched/lib/modules.nix:103:50, called from /nix/store/1dn94281mb4c64z6bccaw9v6wc8s7ipi-nixpkgs-patched/lib/lists.nix:96:32:
while evaluating 'unifyModuleSyntax' at /nix/store/1dn94281mb4c64z6bccaw9v6wc8s7ipi-nixpkgs-patched/lib/modules.nix:118:34, called from /nix/store/1dn94281mb4c64z6bccaw9v6wc8s7ipi-nixpkgs-patched/lib/modules.nix:109:11:
while evaluating 'applyIfFunction' at /nix/store/1dn94281mb4c64z6bccaw9v6wc8s7ipi-nixpkgs-patched/lib/modules.nix:144:29, called from /nix/store/1dn94281mb4c64z6bccaw9v6wc8s7ipi-nixpkgs-patched/lib/modules.nix:109:39:
while evaluating 'isFunction' at /nix/store/1dn94281mb4c64z6bccaw9v6wc8s7ipi-nixpkgs-patched/lib/trivial.nix:164:16, called from /nix/store/1dn94281mb4c64z6bccaw9v6wc8s7ipi-nixpkgs-patched/lib/modules.nix:144:68:
undefined variable 'reditrc' at /home/danbst/power-profile/profiles/base.nix:100:20
```
