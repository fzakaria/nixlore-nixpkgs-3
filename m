From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lib/strings.nix: fixes & additions
Date: Sun, 06 May 2018 20:52:28 +0000
Message-ID: <40048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40048
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds 3 new functions:

-makeXdgPath
-makeInfoPath
-makeManPath

Also allows you to put null in a search path. So something like this will work:

```
lib.makeSearchPath "lib" [ libxml2 libintl ]
```

(notice that libintl will be null on Glibc systems).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40048
base-commit: 295815bec71ccee51cbc35582e7300df00c7fd6b
