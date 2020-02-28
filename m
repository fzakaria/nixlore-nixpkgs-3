From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OfBorg eval broken
Date: Fri, 28 Feb 2020 22:13:52 +0000
Message-ID: <81325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81325
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regressioin introduced in https://github.com/NixOS/nixpkgs/pull/79819 as noted by @cole-h  https://github.com/NixOS/nixpkgs/pull/79819#commitcomment-37547555

`shellcheck` package was marked broken.
```
$ nix-build -A shellcheck
error: Package ‘ShellCheck-0.7.0’ in /home/jon/projects/nixpkgs/pkgs/development/haskell-modules/hackage-packages.nix:17881 is marked as broken, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.

(use '--show-trace' to show detailed location information)
```
which is included in OfBorg's evaluation:

example error:
```
while evaluating the attribute 'handled' at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/hetzner-sb65-1083082-hel1-dc2/pkgs/stdenv/generic/check-meta.nix:251:7:
while evaluating 'handleEvalIssue' at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/hetzner-sb65-1083082-hel1-dc2/pkgs/stdenv/generic/check-meta.nix:147:38, called from /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/hetzner-sb65-1083082-hel1-dc2/pkgs/stdenv/generic/check-meta.nix:252:14:
Failed to evaluate ShellCheck-0.7.0: «broken»: is marked as broken
```

cc @peti @grahamc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81325
