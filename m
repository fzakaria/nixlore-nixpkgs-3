From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sage: add patch to debug transient issue
Date: Sat, 03 Aug 2019 16:49:04 +0000
Message-ID: <65802.c517938756@nixpkgs.nixlore.dev>
In-Reply-To: <65802@nixpkgs.nixlore.dev>
References: <65802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65802#issuecomment-517938756
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, that works for a quick reproducer (native 16 threads).  [sage-tests-plot.log](https://github.com/NixOS/nixpkgs/files/3464077/sage-tests-plot.log)  Unfortunately, the files with more information are not there:
```
ls -lA /tmp/nix-build-sage-tests-8.8.drv-0/sage-home/.sage/temp/localhost/
total 12
drwxr-xr-x 6 nixbld1 nixbld 3900 Aug  3 18:39 1177
-rw-r--r-- 1 nixbld1 nixbld 6023 Aug  3 18:39 cleaner.log
-rw-r--r-- 1 nixbld1 nixbld    3 Aug  3 18:37 cleaner.pid
```
and in the log I see lines like
```
Process $NUM is no longer running, so we clean up
```
Perhaps you know (easily) how to disable the cleaning?  It actually doesn't make much sense to me to clean logs of failed tests, but what do I know about this...
