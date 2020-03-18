From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitea migration after upgrade failed
Date: Wed, 18 Mar 2020 20:30:49 +0000
Message-ID: <82879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82879
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today updated nixos unstable and got this:

```
Mar 18 21:15:58 nixos gitea[15955]: 2020/03/18 21:15:58 .../xorm/session_raw.go:76:queryRows() [I] [SQL] SELECT `name` FROM `user` WHERE `id`=? LIMIT 1 []interface {}{2} - took: 34.418µs
Mar 18 21:15:58 nixos gitea[15955]: 2020/03/18 21:15:58 .../xorm/session_raw.go:76:queryRows() [I] [SQL] SELECT `name` FROM `user` WHERE `id`=? LIMIT 1 []interface {}{2} - took: 33.698µs
Mar 18 21:15:58 nixos gitea[15955]: 2020/03/18 21:15:58 .../xorm/session_raw.go:76:queryRows() [I] [SQL] SELECT `name` FROM `user` WHERE `id`=? LIMIT 1 []interface {}{2} - took: 35.319µs
Mar 18 21:15:58 nixos gitea[15955]: 2020/03/18 21:15:58 routers/init.go:100:GlobalInit() [F] Failed to initialize issue indexer: leveldb: manifest corrupted (field 'comparer'): missing [file=MANIFEST-000542]
Mar 18 21:15:58 nixos gitea[15955]: 2020/03/18 21:15:58 .../xorm/session_raw.go:76:queryRows() [I] [SQL] SELECT `name` FROM `user` WHERE `id`=? LIMIT 1 []interface {}{2} - took: 36.98µs
Mar 18 21:15:58 nixos systemd[1]: gitea.service: Main process exited, code=exited, status=1/FAILURE
Mar 18 21:15:58 nixos systemd[1]: gitea.service: Failed with result 'exit-code'.
Mar 18 21:15:59 nixos systemd[1]: gitea.service: Scheduled restart job, restart counter is at 5.
Mar 18 21:15:59 nixos systemd[1]: Stopped gitea.
```

Any idea how to fix that?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82879
