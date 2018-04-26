From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: procps tools report version UNKNOWN in master
Date: Thu, 26 Apr 2018 10:34:24 +0000
Message-ID: <39538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39538
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

From a recent checkout, where the version of procps is advanced to 3.3.14,
happens also for unaltered master.

```
[nix-shell:~/external/nixpkgs]$ nix-build -A procps-ng .
/nix/store/l1psmkc7fy1l28qxnxhz5n2whm2y4hgi-procps-3.3.14

[nix-shell:~/external/nixpkgs]$ result/bin/kill -V
kill from procps-ng UNKNOWN
```

and under nix-shell

```
[nix-shell:~/external/nixpkgs]$ cd /tmp/test

[nix-shell:/tmp/test]$ ls
source

[nix-shell:/tmp/test]$ cd source

[nix-shell:/tmp/test/source]$ ./kill -V
lt-kill from procps-ng UNKNOWN
```

even weirder with the `lt-kill` thing.

### Steps to reproduce

Just issue the commands above.

Doesn't happen with release-18.03, so probably some issue with a more recent autotools version.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39538
