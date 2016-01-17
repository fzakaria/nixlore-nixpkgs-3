From: "badmutex" <badmutex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] popfile: init at 1.1.3
Date: Sun, 17 Jan 2016 04:16:02 +0000
Message-ID: <12436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12436
X-GitHub-Login: badmutex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested popfile with imap on 64 bit linux NixOS 15.09.

Some important notes: default popfile configuration assumes 
1. the ability to modify the contents of its installation directory 
2. it is being run from its installation directory

To get around this,  specify `POPFILE_USER` and `POPFILE_ROOT` before calling `popfile.pl`.
For instance, while testing, I ran it like so:

```
POPFILE_ROOT=$(readlink -f result/bin) POPFILE_USER=/tmp/popfile-test ./result/bin/popfile.pl
```

The details on what these variables do is provided in the [popfile documentation](http://getpopfile.org/docs/howtos:multiusers).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12436
base-commit: eeb3600e55649f143291aafcf86538f43f517f4f
