From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The state of Nix on OS X
Date: Thu, 29 Sep 2016 06:30:58 +0000
Message-ID: <18506.c250381875@nixpkgs.nixlore.dev>
In-Reply-To: <18506@nixpkgs.nixlore.dev>
References: <18506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18506#issuecomment-250381875
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's something I don't get, and maybe @copumpkin or someone else can provide the rationale. 

Pretty much anything in nixpkgs that uses `autoconf` to build, and `clock_gettime` and friends at compile-time, breaks on macOS 10.12. Apple added `clock_gettime` functionality in 10.12, so the dylibs support it, but the headers being pulled in from various old pre-10.12 source releases do not. So if, for example, your `autoconf` stage tries to build a `clock_gettime` example program (presumably they extern the symbol in the example program?), it will show up in `config.h` but then won't compile in the actual build stage.

Why does Darwin stdenv symlink the system's dylibs, but then use the header files from a downloaded source release?

This is a major show-stopper right now as pretty much anything that uses `glib` won't compile on 10.12. You can't even build `nix` at the moment, neither in staging nor in master.

(edit: ahh, re-reading the thread above, are the include files not installed unless you've installed the Xcode command-line utilities?)
