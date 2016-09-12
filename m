From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make NixOS module to update apropos database
Date: Mon, 12 Sep 2016 04:06:02 +0000
Message-ID: <14472.c246238947@nixpkgs.nixlore.dev>
In-Reply-To: <14472@nixpkgs.nixlore.dev>
References: <14472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14472#issuecomment-246238947
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jerith666 Putting the output in a store and writing a proper module is pretty straightforwards:
1. In postInstall, delete _man_db.conf_ and place a symbolic link to _/etc/man_db.conf_.
2. Write a system module that creates _/etc/man_db_'s MANDB_MAP to point to an output store and executes mandb.
3. Write a user module that creates _~/.manpath_ similarly to _/etc/man_db_ (see my PR).
4. Write a user module that executes _mandb -u_.

p.s. look in _nixos/modules/programs/spacefm.nix_ on how step 1 can be done.
_nixos/modules/misc/locate.nix_ takes the easy way out and uses _/var_ but it might still be worth a look.
_nixos/modules/config/fonts/fontconfig.nix_ builds it's cache/database in a store dir so that's what you're after.

p.p.s: @dezgeg suggested https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/system-path.nix#L148 but I think that will only resolve the system database.
