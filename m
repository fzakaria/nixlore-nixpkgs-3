From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: Make systemd support configurable
Date: Tue, 23 Jul 2019 02:53:01 +0000
Message-ID: <61581.c514032839@nixpkgs.nixlore.dev>
In-Reply-To: <61581@nixpkgs.nixlore.dev>
References: <61581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61581#issuecomment-514032839
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks systemd support for postgresql on master resulting in the systemd service being killed due to timeout because postgresql won't notify systemd, see this journal log:

```
1563849511.732376 trolovo systemd[1]: Starting PostgreSQL Server...
1563849511.786683 trolovo g8fqi5ssqms72x760xg3njcgncp1b27w-unit-script-postgresql-start[19562]: LOG:  database system was shut down at 2019-07-23 02:34:59 GMT
1563849511.791724 trolovo g8fqi5ssqms72x760xg3njcgncp1b27w-unit-script-postgresql-start[19562]: LOG:  MultiXact member wraparound protections are now enabled
1563849511.792795 trolovo g8fqi5ssqms72x760xg3njcgncp1b27w-unit-script-postgresql-start[19562]: LOG:  database system is ready to accept connections
1563849511.793021 trolovo g8fqi5ssqms72x760xg3njcgncp1b27w-unit-script-postgresql-start[19562]: LOG:  autovacuum launcher started
1563849631.761013 trolovo systemd[1]: postgresql.service: Start operation timed out. Terminating.
1563849631.763162 trolovo g8fqi5ssqms72x760xg3njcgncp1b27w-unit-script-postgresql-start[19562]: LOG:  received fast shutdown request
1563849631.763162 trolovo g8fqi5ssqms72x760xg3njcgncp1b27w-unit-script-postgresql-start[19562]: LOG:  aborting any active transactions
1563849631.763837 trolovo g8fqi5ssqms72x760xg3njcgncp1b27w-unit-script-postgresql-start[19562]: LOG:  autovacuum launcher shutting down
1563849631.763948 trolovo g8fqi5ssqms72x760xg3njcgncp1b27w-unit-script-postgresql-start[19562]: LOG:  shutting down
1563849631.809723 trolovo g8fqi5ssqms72x760xg3njcgncp1b27w-unit-script-postgresql-start[19562]: LOG:  database system is shut down
1563849631.810316 trolovo systemd[1]: postgresql.service: Failed with result 'timeout'.
1563849631.810877 trolovo systemd[1]: Failed to start PostgreSQL Server.
```
