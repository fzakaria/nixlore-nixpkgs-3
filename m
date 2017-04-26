From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add a fake uname implementation to the Linux stdenv (that returns hardcoded values)
Date: Wed, 26 Apr 2017 10:59:29 +0000
Message-ID: <25240.c297357017@nixpkgs.nixlore.dev>
In-Reply-To: <25240@nixpkgs.nixlore.dev>
References: <25240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25240#issuecomment-297357017
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not really in favor of this. It seems a bit hacky and adds considerable complexity to stdenv. (E.g. you have to be careful to ensure that fake-uname appears before coreutils' uname.)

An alternative would be to patch coreutils' uname to return a deterministic value based on some environment variable (say `NIX_UNAME=<sysname>:<machine>:...`). Also hacky but it would probably be just a few lines of code and wouldn't require duplicating all of uname's argument parsing. It wouldn't fix the `uname()` syscall, but please let's not do global `LD_PRELOAD` hacks or (shudder) systemtap magic just for `go`.

(Actually the environment variable hack could also be done in Glibc's `uname()`. Then it would work for everything except direct syscalls.)
