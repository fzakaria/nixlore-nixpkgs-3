From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] idea: fix problems with openjdk8
Date: Sat, 23 Jan 2016 12:51:26 +0000
Message-ID: <12568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12568
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As described in #12555, the reason current IntelliJ versions fail to run with our openjdk8 is the following:

The imgscalr library tries to load the `GRAY.pf` ICC profile, which is located in `$out/lib/openjdk/jre/lib/cmm`.  The `java.awt.color.ICC_Profile` class handles this request, and (probably for security reasons) checks that `GRAY.pf` is indeed located in the `lib/cmm` directory.  However, at the moment `GRAY.pf` is a symlink to the corresponding file in the `$jre` output--i.e. not in the aforementioned directory--and hence this check fails:

``` java
return (f.isFile() && isChildOf(f, dir)) ? f : null;
```

This PR fixes the symlinks in the openjdk8 package, and then makes the IntelliJ package use openjdk8 by default again.

I'd really like to make the jdk easily overridable though, however I'm not familiar with the `makeOverridable` infrastructure.  Any pointers/ideas?

cc @edwtjo

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12568
base-commit: 29785c5b7a6285bccf13ae0e0895c79b1497265e
