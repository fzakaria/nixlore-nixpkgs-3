From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgres initdb doesn't work from command line in nix-shell
Date: Wed, 08 Feb 2023 17:58:22 +0000
Message-ID: <82732.c1423023180@nixpkgs.nixlore.dev>
In-Reply-To: <82732@nixpkgs.nixlore.dev>
References: <82732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82732#issuecomment-1423023180
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even providing -L does not work, since apparently other scripts try to do the same things:

```
ᐅ initdb -L /nix/store/ic0dc8iy6g880wjp92wrakkaln5k92iq-postgresql-14.6/share/postgresql tmp
The files belonging to this database system will be owned by user "jfelice".
This user must also own the server process.

The database cluster will be initialized with locale "en_US.UTF-8".
The default database encoding has accordingly been set to "UTF8".
The default text search configuration will be set to "english".

Data page checksums are disabled.

fixing permissions on existing directory tmp ... ok
creating subdirectories ... ok
selecting dynamic shared memory implementation ... posix
selecting default max_connections ... 20
selecting default shared_buffers ... 400kB
selecting default time zone ... America/New_York
creating configuration files ... ok
running bootstrap script ... 2023-02-08 12:54:42.599 EST [65025] FATAL:  could not open directory "/run/current-system/sw/share/postgresql/timezonesets": No such file or directory
2023-02-08 12:54:42.599 EST [65025] HINT:  This may indicate an incomplete PostgreSQL installation, or that the file "/run/current-system/sw/bin/postgres" has been moved away from its proper location.
child process exited with exit code 1
initdb: removing contents of data directory "tmp"
```
