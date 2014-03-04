From: "civodul" <civodul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate system(3) without /bin/sh
Date: Tue, 04 Mar 2014 20:59:48 +0000
Message-ID: <1434.c36674592@nixpkgs.nixlore.dev>
In-Reply-To: <1434@nixpkgs.nixlore.dev>
References: <1434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1434#issuecomment-36674592
X-GitHub-Login: civodul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eelco Dolstra notifications@github.com skribis:

> Maybe the easiest solution is to look up `sh` in $PATH (as done in https://gitorious.org/guix/guix/source/5d4fd2671aaadc5b0b7e0c331fa5e2a1d7e5c4d8:distro/packages/patches/glibc-bootstrap-system.patch), except for setuid programs, which would fall back to /bin/sh.

We purposefully limited that approach to the bootstrap glibc, on the
grounds that it may break expectations, and/or lead to security issues.

For instance, if a program or library fiddles with $PATH, then
subsequent calls to system(3) or popen(3) could behave differently.

Ludo’.
