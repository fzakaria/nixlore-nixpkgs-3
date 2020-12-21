From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: allowUnfreePredicate steam not working
Date: Mon, 21 Dec 2020 12:10:56 +0000
Message-ID: <55678.c748942356@nixpkgs.nixlore.dev>
In-Reply-To: <55678@nixpkgs.nixlore.dev>
References: <55678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55678#issuecomment-748942356
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix-shell` uses a different Nixpkgs config than system-wide NixOS configuration, so that's to be expected.

Ah, I misunderstood that then. Then AFAICS this is fixed: it works for me in configuration.nix with:
```
  nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
    "steam"
    "steam-original"
    "steam-runtime"
  ];
```
and in ~/.config/nixpkgs/config.nix with:
```
  allowUnfreePredicate = pkg: builtins.elem ((import <nixpkgs> {}).lib.getName pkg) [
    "steam"
    "steam-original"
    "steam-runtime"
  ];
```
I guess it's good to keep nix-shell as 'pure' as possible, though, so I'll just allow unfree packages selectively on the command-line or in my `shell.nix`.

Sorry about the noise ;)
