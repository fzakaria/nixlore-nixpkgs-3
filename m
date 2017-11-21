From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document Postgresql upgrade
Date: Tue, 21 Nov 2017 18:28:57 +0000
Message-ID: <7454.c346118275@nixpkgs.nixlore.dev>
In-Reply-To: <7454@nixpkgs.nixlore.dev>
References: <7454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7454#issuecomment-346118275
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case someone runs into the same issue as me, I am documenting the procedure I used to upgrade a PostgreSQL database that was being used (only) for Hydra.

I tried to follow @Shados's procedure above, but as I mentioned before, to use `pg_dumpall` as @Shados suggested I needed to change the PostgreSQL user mapping in the Hydra module as specified in my comment just above this one, otherwise I would get a `Peer authentication failed for user "root"` message.

However, to read the database dump back into the new PostgreSQL installation I had to change the user mapping as follows:
```diff
-        hydra-users root hydra
+        hydra-users root postgres
+        hydra-users postgres postgres
```
... and then, after activating the configuration, I needed to run the `psql` command in the following way (as root): `sudo -u postgres psql -f db_dump.out postgres`

After doing this, the upgrade from PostgreSQL 9.4 to 9.6 seems to have completed successfully.
