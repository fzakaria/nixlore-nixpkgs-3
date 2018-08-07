From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] Overhaul PostgreSQL packaging, native extensions, and NixOS support
Date: Tue, 07 Aug 2018 00:28:31 +0000
Message-ID: <38698.c410894310@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698#issuecomment-410894310
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thoughtpolice I added extra tests for some extensions in:

https://github.com/thoughtpolice/nixpkgs/compare/pgsql-fixes...LumiGuide:pgsql-fixes-extra-tests

I leave it up to you to decide to merge this into your PR.

I made it so the extra tests are easily disableable which is handy if you want to debug the tests and don't want the extra complexity of certain extensions.

@nbp in the process I discovered that merging options like [`services.postgresql.plugins`](https://github.com/NixOS/nixpkgs/blob/7e937697dcad230880d541c339716c9f6f06fa76/nixos/modules/services/databases/postgresql.nix#L143) produce the evaluation error `error: value is a list while a set was expected, at nixpkgs/lib/options.nix:77:23`. These options should be assigned a function that takes an attribute set and returns a list with a selection of the values in the input set. Merging these options should create a new function that applies the functions of all the options to the input set and concatenates the resulting lists.

For this [I created the `selectorFunction` type](https://github.com/thoughtpolice/nixpkgs/commit/fec24c27ddf7d34b2252d2068349fdb44995b00c). It's currently defined in the postgresql module but there are at least 6 other places in nixpkgs that use these type of options:

* [`services.gitit.extraPackages`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/gitit.nix#L44)
* [`services.ihaskell.extraPackages`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/ihaskell.nix#L22)
* [`services.octoprint.plugins`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/octoprint.nix#L68)
* [`services.xserver.windowManager.xmonad.extraPackages`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/window-managers/xmonad.nix#L30)
* [`services.xserver.windowManager.exwm.extraPackages`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/window-managers/exwm.nix#L27)
* [`services.hoogle.packages`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/development/hoogle.nix#L27)

What do you think about moving the `selectorFunction` type to `lib/types.nix` and patching these module to use it?

If you agree I'll make a PR to do this.
