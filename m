From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Redis won't start (who/what changed DB permissions?)
Date: Sun, 06 Sep 2015 20:38:25 +0000
Message-ID: <9687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9687
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed this today (on release-15.09, not that I think it matters much):

```
● redis.service - Redis Server
   Loaded: loaded (/nix/store/142hjx9hqjs8jildv5q1v75l4r7sdc2l-unit-redis.service/redis.service)
   Active: failed (Result: exit-code) since sø. 2015-09-06 22:12:54 CEST; 15ms ago
  Process: 9958 ExecStart=/nix/store/bfwcmnyqp9r2c64awgaifmsbli7vbb0f-redis-3.0.2/bin/redis-server /nix/store/dlpp696byx54wxxgcz1cbpbyqixgsi70-redis.conf (code=exited, status=1/FAILURE)
 Main PID: 9958 (code=exited, status=1/FAILURE)

sep. 06 22:12:54 mini systemd[1]: Starting Redis Server...
sep. 06 22:12:54 mini systemd[1]: Started Redis Server.
sep. 06 22:12:54 mini redis-server[9958]: Can't chdir to '/var/lib/redis': Permission denied
sep. 06 22:12:54 mini systemd[1]: redis.service: main process exited, code=exited, status=1/FAILURE
sep. 06 22:12:54 mini systemd[1]: Unit redis.service entered failed state.
sep. 06 22:12:54 mini systemd[1]: redis.service failed.
```

I've had redis running for months, and suddenly it gets permission denied to its DB path? How can that happen? Currently:

```
$ sudo ls -l /var/lib/redis/
total 148
-rw-r--r-- 1 96 nogroup 148080 juni  14 00:23 dump.rdb
$ sudo namei -l /var/lib/redis/
f: /var/lib/redis/
drwxr-xr-x root root /
drwxr-xr-x root root var
drwxr-xr-x root root lib
drwx------ 96   root redis
```

UID 96 was what the 'keys' user used before it was disabled (in nixos/modules/misc/ids.nix). Why does that user own /var/lib/redis?

Worked around with

```
$ sudo chown redis /var/lib/redis/
$ sudo chown redis /var/lib/redis/dump.rdb
```

We can make this situation fix itself (but not the cause of it) by making the init script always set correct permissions. Currently the init script looks like this:

```
          if ! test -e ${cfg.dbpath}; then
              install -d -m0700 -o ${cfg.user} ${cfg.dbpath}
          fi
```

(Ref. https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/databases/redis.nix#L211-L215)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9687
