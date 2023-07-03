From: "chreekat" <chreekat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgres initdb doesn't work from command line on Nixos
Date: Mon, 03 Jul 2023 13:50:39 +0000
Message-ID: <23655.c1618321203@nixpkgs.nixlore.dev>
In-Reply-To: <23655@nixpkgs.nixlore.dev>
References: <23655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23655#issuecomment-1618321203
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has this regressed on NixOS 23.05? There is no postgresql directory in /run/current-system/sw/share on my system suddenly.

```
/run/current-system/sw/bin/pg_ctl initdb -D /home/b/HaskellFoundation/.postgres-work
The files belonging to this database system will be owned by user "b".
This user must also own the server process.

initdb: error: file "/run/current-system/sw/share/postgresql/postgres.bki" does not exist
This might mean you have a corrupted installation or identified
the wrong directory with the invocation option -L.
pg_ctl: database system initialization failed
make: *** [db.makefile:35: /home/b/HaskellFoundation/.postgres-work/PG_VERSION] Error 1

[b@kuusi:~/HaskellFoundation]$
```
