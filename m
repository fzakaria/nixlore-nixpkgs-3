From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: macOS: ranlib timestamp resolution bugs break parallel builds?
Date: Thu, 29 Nov 2018 11:15:42 +0000
Message-ID: <51221.c442797197@nixpkgs.nixlore.dev>
In-Reply-To: <51221@nixpkgs.nixlore.dev>
References: <51221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51221#issuecomment-442797197
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yikes. Why doesn't it break more parallel builds? I posted this speculation (about the postgresql bug) to their mailing list:

> This bug seems to be tickled because two different Makefiles use attempt to build the same target at the same time, using a tool (macOS `libtool`/`ranlib`, albeit through a recursive `$(MAKE)` invocation) that doesn't support subsecond timestamps, on a filesystem that does (APFS). That's a bit of a corner case. I speculate that building a static library with a nonrecursive `Makefile` would only kick off one build of the `.a` file, because make will only invoke the command once as it walks the DAG of dependencies.
