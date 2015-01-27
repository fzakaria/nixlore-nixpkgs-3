From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libc: purity problems with `/bin/sh` used to implement `system(3)`
Date: Tue, 27 Jan 2015 11:43:15 +0000
Message-ID: <1424.c71633653@nixpkgs.nixlore.dev>
In-Reply-To: <1424@nixpkgs.nixlore.dev>
References: <1424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1424#issuecomment-71633653
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra so during a build it calls `sh` and otherwise `/bin/sh`? Won't
that give purity problems outside builds (as well as hard-to-debug issues
when a different `sh` ends up in the path)?

If not `/bin/sh`, how do we get the full path to sh in glibc?
On Tue Jan 27 2015 at 12:17:06 PM Eelco Dolstra notifications@github.com
wrote:

> Having thought about it a bit, I think the least intrusive/ugly solution
> is to have system() and popen() look for sh in $PATH, but only if we're
> in a Nix build. So basically to apply patch [1], but conditional at runtime
> on some environment variable like $NIX_STORE. This variable would have to
> be added to sysdeps/generic/unsecvars.h to prevent problems with setuid
> binaries. This approach would get rid of the dependency on /bin/sh in Nix
> builds, while circumventing the cyclic dependency between glibc and bash.
> 
> We would have to do something similar for gawk [2].
> 
> [1]
> https://gitorious.org/guix/guix/source/5d4fd2671aaadc5b0b7e0c331fa5e2a1d7e5c4d8:distro/packages/patches/glibc-bootstrap-system.patch
> [2]
> https://gitorious.org/guix/guix/source/5d4fd2671aaadc5b0b7e0c331fa5e2a1d7e5c4d8:distro/packages/patches/gawk-shell.patch
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/1424#issuecomment-71630803.
