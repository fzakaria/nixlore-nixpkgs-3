From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `boot.cleanTmpDir=true` removes files in /tmp too late
Date: Tue, 04 Nov 2014 03:31:16 +0000
Message-ID: <4825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4825
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See the following:

```
# systemctl status systemd-tmpfiles-setup.service
● systemd-tmpfiles-setup.service - Create Volatile Files and Directories
   Loaded: loaded (/nix/store/6j1c354bzz70ylbh4cd0c3x165ic6hh2-systemd-212/example/systemd/system/systemd-tmpfiles-setup.service)
   Active: active (exited) since Tue 2014-11-04 04:04:08 CET; 19min ago

# systemctl status postgresql.service
● postgresql.service - PostgreSQL Server
   Loaded: loaded (/nix/store/q5rk80hmxy57ndl4zh0lq50bw3bcwza8-unit-postgresql.service/postgresql.service)
   Active: active (running) since Tue 2014-11-04 04:04:06 CET; 20min ago
```

As you can see, PostgreSQL was started _before_ `systemd-tmpfiles-setup.service` was finished.

The result was that PostgreSQL's Unix socket created in `/tmp/.s.PGSQL.5432` got deleted and clients are not able to connect to it anymore.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4825
