From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libarchive on darwin on staging-next can't find lzma.h
Date: Thu, 02 Jan 2020 00:17:41 +0000
Message-ID: <76775.c570095832@nixpkgs.nixlore.dev>
In-Reply-To: <76775@nixpkgs.nixlore.dev>
References: <76775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76775#issuecomment-570095832
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the build log, the build likely fails because of an impurity:
```
checking for sys/mkdev.h... no
checking sys/mount.h usability... yes
checking sys/mount.h presence... yes
checking for sys/mount.h... yes
checking sys/param.h usability... ./configure: line 1734: cannot create temp file for here-document: No space left on device
./configure: line 1642: conftest.err: No space left on device
./configure: line 1666: printf: write error: No space left on device
sed: can't read conftest.c: No such file or directory
./configure: line 1745: printf: write error: No space left on device
no
./configure: line 1749: printf: write error: No space left on device
checking sys/param.h presence... ./configure: line 1751: cannot create temp file for here-document: No space left on device
./configure: line 1680: conftest.i: No space left on device
./configure: line 1703: printf: write error: No space left on device
sed: can't read conftest.c: No such file or directory
./configure: line 1761: printf: write error: No space left on device
```
