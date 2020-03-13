From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document Postgresql upgrade
Date: Fri, 13 Mar 2020 20:07:36 +0000
Message-ID: <7454.c598891822@nixpkgs.nixlore.dev>
In-Reply-To: <7454@nixpkgs.nixlore.dev>
References: <7454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7454#issuecomment-598891822
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone else stumbles on this, pg_upgrade seems to work now.

I realized after upgrade that my db got reinitialized, so steps for me were much more brutish than that post, but in a nutshell:
 * with new postgresql running, clear whatever got reinitialized (pg_upgrade won't run if there are data around, but won't tell you what to remove... `\l` lists databases, don't know how to list users, I guessed)
   * drop database whatever;
   * drop user whatever;
 * stop postgresql.service
 * figure path for old binaries, e.g. `ls /nix/store/*postgresql-<oldversion>*/bin/psql` and copy it somewhere.
 * run the actual pg_upgrade as `postgres` user: `pg_upgrade -b /nix/store/j6maph2088c5bzrmzi30d6wp080y3avi-postgresql-9.6.15/bin/ -B /nix/store/vnbch669p9h6ydyy98cd2r1clmv^Cx5r-postgresql-11.7/bin/ -d /var/lib/postgresql/9.6/ -D /var/lib/postgresql/11.1/`
 * restart the postgresql service

if all went well after some testing pg_upgrade suggests removing the old db with `./delete_old_cluster.sh`

(disclaimer: Don't blame me if that eats your data)
