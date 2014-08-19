From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: all-containers.service fails to start if no containers currently exist
Date: Tue, 19 Aug 2014 01:23:08 +0000
Message-ID: <3662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3662
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MP2E:~$ systemctl status all-containers.service                                                                                                                                                                                              ~
● all-containers.service - All Containers
   Loaded: loaded (/nix/store/jvlmbbrmafa2lziw3mzxlprp6y0n0mpf-unit/all-containers.service)
   Active: failed (Result: exit-code) since Mon 2014-08-18 18:20:09 PDT; 1min 34s ago
  Process: 1606 ExecStart=/nix/store/frxyaggh1nmzm3j8v4mnfmj0i0v0545p-unit-script/bin/all-containers-start (code=exited, status=1/FAILURE)
 Main PID: 1606 (code=exited, status=1/FAILURE)

Aug 18 18:20:15 applicative all-containers-start[1606]: /nix/store/frxyaggh1nmzm3j8v4mnfmj0i0v0545p-unit-script/bin/all-containers-start: line 5: /etc/containers/*.conf: No such file or directory

/etc/containers didn't exist in the first place, but even after creating the directory this script fails on every startup. Simply displaying a failure seems like the wrong behavior to me, all-containers.nix needs to take into account that some users aren't using containers(yet).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3662
