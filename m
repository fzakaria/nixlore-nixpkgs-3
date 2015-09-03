From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "mass-replace deprecated usage of find -perm (Fixes #9044)"
Date: Thu, 03 Sep 2015 13:46:57 +0000
Message-ID: <9603.c137452134@nixpkgs.nixlore.dev>
In-Reply-To: <9603@nixpkgs.nixlore.dev>
References: <9603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9603#issuecomment-137452134
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a little recap of everything (with some new stuff):

GOAL: We want a cross-platform way of finding executable files in bash scripts that can also be used during bootstrap. Unfortunately the various `find` implementations don't agree on their arguments.

BSD find (and thus OSX), busybox find and GNU findutils v4.4.2 (latest stable release and current NixOS version) all support `-type f -perm +0100`.

GNU findutils v4.4.2's man page says that `-perm +...` is deprecated and `-perm /...` should be used instead.

Cygwin is distribution findutils [versions 4.5.11 and 4.5.12](http://mirror.pkill.info/cygwin/x86_64/release/findutils/) which are [alpha releases](ftp://alpha.gnu.org/findutils/). These version have removed the `-perm +...` flag entirely. 

findutils is the only implementation which supports the `-executable` flag which does the same thing as `-perm +0100`.

The POSIX standard specifies [neither the `-perm +...` nor the `-perm /` and `-executable` options](http://pubs.opengroup.org/onlinepubs/9699919799/utilities/find.html) (unlike what I said previously) which probably explains the incompatibilities.

So in short there is no easy way to be cross-platform. I would suggest to revert for now since Darwin has more users and then provide a `find-executable` shim that works in a cross-platform way.

Even more info: https://stackoverflow.com/questions/4458120/unix-find-search-for-executable-files#answer-29039160
