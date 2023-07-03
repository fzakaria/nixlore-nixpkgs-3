From: "chreekat" <chreekat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgres initdb doesn't work from command line in nix-shell
Date: Mon, 03 Jul 2023 13:49:05 +0000
Message-ID: <82732.c1618316189@nixpkgs.nixlore.dev>
In-Reply-To: <82732@nixpkgs.nixlore.dev>
References: <82732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82732#issuecomment-1618316189
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears fixed for me on NixOS 23.05. (Ironically, #23655 seems to have regressed for me)

```
[b@kuusi:~/Projects/dotfiles/nixos]$ ns -p postgresql
[nix-shell:~/Projects/dotfiles/nixos]$ which pg_ctl
/nix/store/a0hcylfjxz0qbq2z90bzs1ps6940y2b0-postgresql-14.8/bin/pg_ctl

[nix-shell:~/HaskellFoundation]$ make -f db.makefile
/nix/store/a0hcylfjxz0qbq2z90bzs1ps6940y2b0-postgresql-14.8/bin/pg_ctl initdb -D /home/b/HaskellFoundation/.postgres-work
The files belonging to this database system will be owned by user "b".
This user must also own the server process.

The database cluster will be initialized with locale "en_GB.UTF-8".
The default database encoding has accordingly been set to "UTF8".
The default text search configuration will be set to "english".

Data page checksums are disabled.

fixing permissions on existing directory /home/b/HaskellFoundation/.postgres-work ... ok
creating subdirectories ... ok
selecting dynamic shared memory implementation ... posix
selecting default max_connections ... 100
selecting default shared_buffers ... 128MB
selecting default time zone ... Europe/Helsinki
creating configuration files ... ok
running bootstrap script ... ok
performing post-bootstrap initialization ... ok
syncing data to disk ... ok

initdb: warning: enabling "trust" authentication for local connections
You can change this by editing pg_hba.conf or using the option -A, or
--auth-local and --auth-host, the next time you run initdb.

Success. You can now start the database server using:

    /nix/store/a0hcylfjxz0qbq2z90bzs1ps6940y2b0-postgresql-14.8/bin/pg_ctl -D /home/b/HaskellFoundation/.postgres-work -l logfile start

pg_isready -q || /nix/store/a0hcylfjxz0qbq2z90bzs1ps6940y2b0-postgresql-14.8/bin/pg_ctl start -w -o "-F -h '' -k /home/b/HaskellFoundation/.postgres-work" -l /home/b/HaskellFoundation/.postgres-work/logfile
waiting for server to start.... done
server started
psql -lqt | cut -f1 -d \| | grep -qw ghc_perf || createdb ghc_perf

[nix-shell:~/HaskellFoundation]$

```
