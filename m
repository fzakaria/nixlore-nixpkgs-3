From: "kragniz" <kragniz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rethinkdb: 2.1.3 -> 2.2.4
Date: Tue, 16 Feb 2016 03:27:46 +0000
Message-ID: <13021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13021
X-GitHub-Login: kragniz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested locally with a few tables and inserts/deletes.

```
[nix-shell:~/git/nixpkgs]$ rethinkdb --version
rethinkdb 2.2.4 (GCC 4.9.3)

[nix-shell:~/git/nixpkgs]$ rethinkdb 
Recursively removing directory /home/kragniz/git/nixpkgs/rethinkdb_data/tmp
Initializing directory /home/kragniz/git/nixpkgs/rethinkdb_data
Running rethinkdb 2.2.4 (GCC 4.9.3)...
Running on Linux 4.4.0 x86_64
Loading data from directory /home/kragniz/git/nixpkgs/rethinkdb_data
Listening for intracluster connections on port 29015
Listening for client driver connections on port 28015
Listening for administrative HTTP connections on port 8080
Listening on addresses: 127.0.0.1, ::1
To fully expose RethinkDB on the network, bind to all addresses by running rethinkdb with the `--bind all` command line option.
Server ready, "lambda_lol_v2w" e02951d7-7c7c-4d78-9ded-92a4e14d2159
warn: Problem when checking for new versions of RethinkDB: HTTP request to update.rethinkdb.com failed.
^CServer got SIGINT from pid 0, uid 0; shutting down...
Shutting down client connections...
All client connections closed.
Shutting down storage engine... (This may take a while if you had a lot of unflushed data in the writeback cache.)
Storage engine shut down.

[nix-shell:~/git/nixpkgs]$
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13021
base-commit: 932d2cbd2c955d80856b2750bfb4059cfe4bee74
