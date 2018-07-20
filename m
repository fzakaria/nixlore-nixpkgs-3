From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Fri, 20 Jul 2018 23:27:30 +0000
Message-ID: <43795.c406750492@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-406750492
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My rule of thumb for static vs shared is:
> 
>     If you're targeting something outside of a Nix store - build static
>     If you're targeting inside of a Nix store - build shared

This makes sense.

> We pretty much need to support both in Nixpkgs

Yes. One of my goals is that nixpkgs becomes _the_ building environment which makes it really easy to build any program so that it works on any Linux distribution, forever.

Other Linux distributions make it really hard to build things statically.

> I can see some of the benefits of always building statically but I think the advantages to shared linking is much greater.

I guess I agree in general but there are some exceptions / other points, like

* Haskell libraries are already statically linked today in nixpkgs and because
  * this makes for much better dead-code elimination (this may also apply to other languages)
  * I've seen dynamically-linked Haskell programs with 100s of `.so` dependencies take up to 2 seconds to show their `--help` text
* Nix(OS) users don't really benefit from the "dependencies can be upgraded cheaply" idea (e.g. patching a libc vulnerability takes only a tiny libc update on other distros) because with nix all downstream dependencies are rebuilt and re-shipped anyway even for the smallest change.
* So they benefit only from the "dependencies can be shared" idea of dynamic linking.

I'd find it very cool if somebody could build a typical NixOS with only static exes and compare what the size difference (and perhaps resident memory difference) is.
