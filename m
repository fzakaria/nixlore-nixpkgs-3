From: "gabriel-laddel" <gabriel-laddel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: An experience with NixOS.
Date: Fri, 10 Jul 2015 16:17:29 +0000
Message-ID: <4952.c120449383@nixpkgs.nixlore.dev>
In-Reply-To: <4952@nixpkgs.nixlore.dev>
References: <4952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4952#issuecomment-120449383
X-GitHub-Login: gabriel-laddel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the info Francois. FTR, NixOS is fundamentally braindamaged. I found it was easier to create my own distribution than to hack around their crud. Details here:

http://gabriel-laddel.github.io/system.html
http://gabriel-laddel.github.io/arsttep.html

On Fri, Jul 10, 2015 at 4:11 PM, François-René Rideau <
notifications@github.com> wrote:

> NB: I'm a Lisp guy who uses and likes NixOS, but isn't a big expert in
> NixOS.
>
> Minor remarks: uiop:run-program has a now reliably portable :directory
> clause.
> If you only care about Unix, then you can use ; to separate commands in a
> single string.
> (If you want to support windows, & might work, but not all implementations
> can successfully use CMD.EXE on Windows, and /bin/sh isn't reliably
> present.)
>
> NixOS isn't perfect, but is accepting patches.
>
> If you're interested in static linking of libfixposix into sbcl images, I
> have recipes that need to be put together into actual code, that you may be
> interested in. If you want a NixOS package with dynamic linking the
> solution is to either enhance cffi so you can statically specify the search
> path, or have a wrapper that initializes the search environment around the
> binary.
>
> Also, the solution to false negatives is that a package breaks if it's
> missing a dependency, so whoever is writing the package specification will
> notice and fix it — and thereafter it will build deterministically.
>
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/4952#issuecomment-120447628.
