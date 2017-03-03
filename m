From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-build can't build Haskell executables that depend on postgresql-libpq
Date: Fri, 03 Mar 2017 20:47:46 +0000
Message-ID: <23454.c284066063@nixpkgs.nixlore.dev>
In-Reply-To: <23454@nixpkgs.nixlore.dev>
References: <23454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23454#issuecomment-284066063
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`stdenv.lib.versionOlder "7.7" ghc.version` evaluates to `true` iff `ghc.version` is *higher* than 7.7, which your GHC almost certainly is. Personally, I find it very hard to remember the order in which the Nix version functions interpret their arguments, but fortunately `nix-repl` can be used to remind myself quickly if I need it:

~~~
$ nix-repl "<nixpkgs>"
Welcome to Nix version 1.11.6. Type :? for help.

Loading ‘<nixpkgs>’...
Added 7240 variables.

nix-repl> lib.versionOlder "7.7" "7.7.1"
true
~~~
