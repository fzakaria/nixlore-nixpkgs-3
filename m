From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gawk segfault
Date: Tue, 24 Feb 2015 22:04:43 +0000
Message-ID: <6554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6554
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On OSX Yosemite, gawk segfaults during build:

```
/bin/bash: line 1: 33468 Abort trap: 6           LC_ALL=${GAWKLOCALE:-C} LANG=${GAWKLOCALE:-C} AWKLIBPATH=../extension/.libs ../gawk -f ./readdir.awk .. > _readdir
make[2]: *** [readdir] Error 134
make[1]: *** [shlib-tests] Error 2
make: *** [check-recursive] Error 1
```

Problem details here: https://gist.github.com/joelteon/3b07197daee6a8be1699

Reverting dad86b4f544db4d497e4bbe769dec0bb3e9cfbd7 fixes the problem.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6554
