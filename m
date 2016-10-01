From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rewrite chroot-user.rb in C/C++
Date: Sat, 01 Oct 2016 15:51:45 +0000
Message-ID: <19047.c250919459@nixpkgs.nixlore.dev>
In-Reply-To: <19047@nixpkgs.nixlore.dev>
References: <19047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19047#issuecomment-250919459
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Several possible issues:
1. We need native `fork` and then `unshare` _before_ any calls to pthreads (or you'll get `EINVAL` or something close); I remember that Go has a runtime so there may be problems;
2. We need several syscalls which may not be readily available, namely `unshare`, `mount` and others. In Ruby I import them from libc dynamically and redefine constants from C by hand, but doing this (especially redefining constants) is one of the reasons I want to move from Ruby in the first place.

However these are only _potential_ problems -- I don't know if they actually exist! I'm actually interested in how this turns out.
