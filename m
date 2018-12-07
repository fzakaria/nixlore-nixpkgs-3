From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3 captures references to build coreutils
Date: Fri, 07 Dec 2018 15:40:27 +0000
Message-ID: <51668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51668
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Things like install prog, mv, and friends used during config are captured.

Eliminated via
```
find $out/lib/python*/config-*-* -type f -print -exec nuke-refs '{}' +
find $out/lib -name '_sysconfigdata_m*.py*' -print -exec nuke-refs '{}' +
```
but I'm sure that's too heavy handed.

For me, the above nuking also "fixes" https://github.com/NixOS/nixpkgs/issues/51465

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51668
