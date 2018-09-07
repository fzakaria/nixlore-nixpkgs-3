From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compilation changes have made undocumented, breaking changes to NixOS
Date: Fri, 07 Sep 2018 18:30:19 +0000
Message-ID: <46320.c419527192@nixpkgs.nixlore.dev>
In-Reply-To: <46320@nixpkgs.nixlore.dev>
References: <46320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46320#issuecomment-419527192
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK there's a few things going on here, and I don't see any easy wins :(.

First some background:

1. The two fundamental platform-picking parameters to all of nixpkgs are `localSystem` and `crossSystem`. https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/default.nix#L20-L27. This has been the case for quite some time: https://github.com/NixOS/nixpkgs/commit/8cd4c31d6b8c6432986edf0ec5d00d2fe1c12854#diff-017a38a631b06991d33857f7681874b3

2. https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/impure.nix does a bunch of heroics to also make legacy `system` and `platform` control `localSystem`:

      1. https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/impure.nix#L15-L25
      2. https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/impure.nix#L78-L80
      3. https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/impure.nix#L84-L87

   It's gross but it does at least work correctly.

On the NixOS we need to do the same sort of heroics, but it doesn't work nearly as well. https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/misc/nixpkgs.nix . Fundamentally, people should be able to set either of `config.system` and `config.localSystem` and then read back the configuration from both two. But this is in fact impossible with the way the module system currently works (with ramifications for overlapping / deprecated interfaces in general. Basically, without something like the `self`-`super` distinction, there's no way to have each "update" the other without creating infinite loops.

Instead here's what's done:

1. Both options use `builtins.currentSystem` for their defaults:
  1. https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/misc/nixpkgs.nix#L143
  2. https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/misc/nixpkgs.nix#L182

2. https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/misc/nixpkgs.nix#L69 Only `localSystem` is set on the nixpkgs side (recall that `impure.nix` will reject if both are set because it's unclear which should take precedence). On the nixos side, `localSystem` does in fact override `system`, which is bad because it's default without `builtins.currrentSystem` will clobber system.

3. https://github.com/NixOS/nixpkgs/pull/38485 made all NixOS modules refer to `config.localSystem.system` instead to match `localSystem` taking precedence and work around that we cannot make `config.system` be updated by `config.localSystem`.
