From: "MrSorcus" <MrSorcus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to build package with dependency, which is not in nixpkgs.
Date: Sat, 11 Nov 2017 21:02:49 +0000
Message-ID: <31456.c343693982@nixpkgs.nixlore.dev>
In-Reply-To: <31456@nixpkgs.nixlore.dev>
References: <31456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31456#issuecomment-343693982
X-GitHub-Login: MrSorcus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gist.github.com/MrSorcus/df0ae0d794c8500f470bd944ce64be9c - Dependency (Binn library).
https://gist.github.com/MrSorcus/56b4307e1d242b531c74ea080532c9a8 - Package (Nix expr for crystal script).
https://gist.github.com/MrSorcus/a907ca926b5d7cac313b97037efc7a0f - Crystal script

Directory - `./test` and files `./test/binn.nix`, `./test/default.nix`, `./test/binding.cr`.
Go to directory `./test/` and call `nix-shell`.

Got error:
```
root@nixos_laptop> nix-shell
error: undefined variable ‘binn’ at ./test/default.nix:20:3
(use ‘--show-trace’ to show detailed location information)
```
Ok, change `binn` to `self.binn`

Now i can be opened nix-shell, but cannot linking with library. Logs here -
 https://gist.github.com/MrSorcus/f329c892e2574e1d74626a3eb2eb50f0
