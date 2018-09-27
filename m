From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud module: init
Date: Thu, 27 Sep 2018 11:29:26 +0000
Message-ID: <47159.c425056067@nixpkgs.nixlore.dev>
In-Reply-To: <47159@nixpkgs.nixlore.dev>
References: <47159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47159#issuecomment-425056067
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a bunch of tests.  Between them, they use the `adminpassFile` and `dbpassFile` features, Redis, Memcached, Postgres, MariaDB.  They also use `davfs2` to log in as the admin user from another test machine (and check that a file was shared).

I'm not really happy about doing stuff like this https://github.com/NixOS/nixpkgs/blob/adad63aa824e137bc3bfea883f414ec7b8b19e26/nixos/tests/nextcloud/basic.nix#L44-L45 but I couldn't find a way to guarantee that FUSE was ready.

I haven't tried this on my own server yet (so neither have I tried a migration from 14.0.0 to 14.0.1), I'll do that as soon as I get a chance.

@flokli do you still see errors like that after migration if you nuke the `$NEXTCLOUD_CONFIG_DIR/../data/appdata_oc*` folders?  I vaguely remember something like that.

@globin are you happy to be put down as a maintainer for the two new ones `with-postgresql-and-redis.nix` and `with-mysql-and-memcached.nix`?
