From: "demin-dmitriy" <demin-dmitriy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] sublime3: make sublime text work with pkexec and gksudo
Date: Wed, 21 Oct 2015 16:43:46 +0000
Message-ID: <10517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10517
X-GitHub-Login: demin-dmitriy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When sublime doesn't have rights to write a file, it asks for root rights by calling either
`/usr/bin/gksudo /bin/cp TMP_FILE FILE`
or
`/usr/bin/pkexec /bin/cp TMP_FILE FILE`
whichever it finds first.
Paths `/usr/bin/pkexec`, `/usr/bin/gksudo` and `/bin/cp` are all hardcoded in sublime_text binary. `/bin/cp` can be simply replaced by `cp` in binary itself (and padded with necessary amount of zero bytes), but to deal with `/usr/bin/pkexec` and `/usr/bin/gksudo` we have to use LD_PRELOAD trick to intercept glibc calls.

Tested it locally with system="i686-linux" and system="x86_64-linux".

cc @wmertens.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10517
base-commit: d85ae6138eb3d246cbf82702c7cfaf7857d45835
