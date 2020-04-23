From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: 2.31.1 -> 2.33.1
Date: Thu, 23 Apr 2020 21:44:05 +0000
Message-ID: <78204.c618687947@nixpkgs.nixlore.dev>
In-Reply-To: <78204@nixpkgs.nixlore.dev>
References: <78204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78204#issuecomment-618687947
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2.34 fails in the same way ([build log](https://gist.github.com/3ca686dee900649908eadf2bb6554b07))

Here are the salient points:
```
coreutils> FAIL: tests/misc/mknod
coreutils> ======================
coreutils> mknod: cannot set permissions of 'f1': Function not implemented
coreutils> mkfifo: cannot set permissions of 'f2': Function not implemented
coreutils> mkdir: cannot change permissions of 'f3': Function not implemented
coreutils> FAIL tests/misc/mknod.sh (exit status: 1)
```
```
coreutils> FAIL: tests/cp/parent-perm-race
coreutils> ===============================
coreutils> cp: preserving permissions for 'd/ownership': Function not implemented
coreutils> FAIL tests/cp/parent-perm-race.sh (exit status: 1)
```
```
coreutils> FAIL: tests/mkdir/perm
coreutils> ======================
coreutils> mkdir: cannot change permissions of 'parent/sub': Function not implemented
coreutils> parent/sub: expected d-wx--x-w-, got d-wx----w-
coreutils> mkdir: cannot change permissions of 'parent/sub': Function not implemented
coreutils> parent/sub: expected d-wx--x-w-, got d-wx----w-
coreutils> FAIL tests/mkdir/perm.sh (exit status: 1)
```
