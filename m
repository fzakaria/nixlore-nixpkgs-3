From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add `pkgs.haskell.lib.packagesFromDirectory` utility
Date: Tue, 03 Jul 2018 22:05:30 +0000
Message-ID: <42923.c402305667@nixpkgs.nixlore.dev>
In-Reply-To: <42923@nixpkgs.nixlore.dev>
References: <42923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42923#issuecomment-402305667
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It'd be nice to ignore missing `${name}/${name}.nix` files, so you can have your packages at the base of your megarepo. Maybe that functionality should be behind a predicate function taking `name`s though.

If you make the first parameter an attrset pattern, such functionality can be added in the future. Future example:

    { directory, ignoreMissing ? false }:
