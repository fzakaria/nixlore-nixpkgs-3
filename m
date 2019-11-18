From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: add authentication option
Date: Mon, 18 Nov 2019 23:02:07 +0000
Message-ID: <68353.c555250666@nixpkgs.nixlore.dev>
In-Reply-To: <68353@nixpkgs.nixlore.dev>
References: <68353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68353#issuecomment-555250666
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Regarding `ensure*` options:** As the author of all `ensure*` options currently in master except the postgresql ones, I'm obviously thinking it's a good idea that helps users. I don't see why every module author and user should code the same functions again and again to create their databases, users, printers and whatever. Yes, those all are inherently stateful and probably never can be done fully declarative due to the impossibility of avoiding manual, stateful user intervention in some cases. But they just work, they provide you with automated printer setup in your fresh nixos install, they don't delete manually configured printers and generally require manual intervention on destructive operations, i.e. they will intentionally never delete your database, under any circumstance. That's why they just `ensure`, and do exactly that, and are helpful.

As this was one of my first big NixOS contributions, I chose the defensive prefix `ensure` for those kind of options, though many other options of this kind exist in NixOS, e.g. many service startup scripts that essentially only *ensure* the data directories are in a somewhat correct state and permissions, but obviously don't delete superfluous files or access permissions, or `config.users.users` would actually be `config.users.ensureUsers` if not set as mutable, which is the current default. Today I'm not sure anymore [whether the `ensure` prefixes really make sense](https://github.com/NixOS/nixpkgs/pull/55510) and whether the prefixes should be everywhere on such options as a warning, or nowhere.

If the community decides though that such options don't belong in NixOS and all users and module authors should go back and write their own bash scripts for that, I will accept that and stop proposung such options.

**Regarding this specific PR:** Seems like a good way to handle passwords for remote users (can't see why one should use that for anything that runs on the same host though) if a secure password hashing is used and / or the hash is stored in a non-accessible location. The default unsalted SHA1 hashing really isn't much better than plaintext passwords.
For more secure password hashing, state of the art seems to be to use [authentication plugins](https://mariadb.com/kb/en/library/authentication-plugins/) for both MariaDB and MySQL, bud sadly they don't have a common secure denominator.

MariaDB offers [https://mariadb.com/kb/en/authentication-plugin-ed25519/](authentication-plugin-ed25519) and MySQL offers [authentication-plugin-sha256](https://dev.mysql.com/doc/refman/8.0/en/sha256-pluggable-authentication.html) (why are both not using or at least offering [actual password hashing functions](https://en.wikipedia.org/wiki/Key_derivation_function)? No idea…)
