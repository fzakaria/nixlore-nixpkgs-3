From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: determinism of the interpreters and bytecode (pyc) files
Date: Sun, 19 Feb 2017 12:51:15 +0000
Message-ID: <22570.c280917082@nixpkgs.nixlore.dev>
In-Reply-To: <22570@nixpkgs.nixlore.dev>
References: <22570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22570#issuecomment-280917082
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've looked at Debian and their patches, but they're not this far yet with reproducible Python builds it seems.

Also interesting.

>> Note that Fedora doesn't even rebuild all the extension modules when bumping CPython to a new maintenance release, let alone rebuilding and re-releasing all the pure Python ones. (RPM supports doing that just fine, but it would mean shipping thousands of updated binary artifacts instead of just one - the new CPython maintenance release)

> Debian/Ubuntu doesn't rebuild extension modules either.  We don't ship .pyc
files in binary packages, but instead build them at install time on the user's
machine.

http://bugs.python.org/issue29514#msg287560

This came up when 3.5.3 changed the *magic* part of the bytecode which typically shouldn't happen in minor releases.

While they don't ship the bytecode, they still compile it during installation time. Since we don't distinguish between the two we have to choose whether we include the bytecode or not. Not including bytecode has a negative impact on the performance.
