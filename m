From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document Postgresql upgrade
Date: Sun, 23 Aug 2015 09:47:07 +0000
Message-ID: <7454.c133808400@nixpkgs.nixlore.dev>
In-Reply-To: <7454@nixpkgs.nixlore.dev>
References: <7454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7454#issuecomment-133808400
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS service module for PostgreSQL, for some unfathomable reason, initializes new databases using a non-standard superuser role name (`root` instead of `postgres`). This makes it a nightmare to get `pg_upgrade` to work right, so forget that. Instead:
1. Swap back to your old version of postgresql
2. As root, dump your entire database to a file somewhere: `pg_dumpall > db_dump.out`
3. Swap to the new version of postgresql
4. As root, read in the database dump: `psql -f db_dump.out postgres` (you'll likely see an error go by about the `root` role already existing, you can ignore this)

For good measure I went and tested this upgrading a 9.2 database to 9.4 under NixOS, worked fine, the applications using it continued on as normal after the import.

---

That said, the real issue here is: why are we initializing databases using a non-standard install  / superuser role name?
