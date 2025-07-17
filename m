From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request intel oneapi
Date: Thu, 17 Jul 2025 13:41:53 +0000
Message-ID: <74148.c3084129804@nixpkgs.nixlore.dev>
In-Reply-To: <74148@nixpkgs.nixlore.dev>
References: <74148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74148#issuecomment-3084129804
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@izelnakri I agree, there's a lot of unneeded complexity. Given that this issue is now roughly half a decade old though, I'd suggest we don't let perfect be the enemy of good here and get something running at all first.

As far as I can tell, there's a few main sources of complexity:

The Intel installer tries to be smart, which could be convenient when used by hand, but when using it for packaging it complicates stuff. The AUR package also does trickery with fakeroot or something similar to get it to work properly. Stuff like the symlinking, .setvars, etc. all could be convenient, but they're basically trying to solve the same issue nix solves for us anyways. For now I'd say we just work with what's there. In the long run, I think it'd make sense to have one package with default Intel OneAPI setup for compatibility, and something akin to an `intelStdenv`, kind of like `clangStdenv`.

VTune and Advisor pull in some legacy dependencies (around 11 years old ones at that, with upstream being actively maintained). Just recently, while I was packaging it, they removed/updated one legacy dependency (hwloc 1).

Lastly, the complexity of C/++ compiler packaging on Nix, which I'm currently reading into. Some references:
- https://nixos.wiki/wiki/C
- https://github.com/NixOS/nixpkgs/tree/nixos-25.05/pkgs/build-support/cc-wrapper
- https://www.youtube.com/watch?v=zEsT4fw1pL0
- https://nixos.org/manual/nixpkgs/stable/#cc-wrapper
- https://nixos.org/guides/nix-pills/20-basic-dependencies-and-hooks.html

If some with more experience in this area of Nix could weigh in, that would be greatly appreciated.

With regards to `intel/llvm`, as far as I understand there's two versions of the Intel compiler; the open-source and the closed-source one. If I understood correctly, the plan is to slowly transition to the open-source one, but currently the closed-source one (which I believe is what the Base Toolkit ships) is the more powerful one.
I think it'd be easiest to just package the Base/HPC Toolkits for now as a kitchen-sink solution, then deal with the open source ones one-by-one after. Those (compiler especially) will probably be quite challenging I assume.

I'd greatly appreciate it if you could try out my PR and play around with the compiler a bit. I was able to get basic C++ compilation to work with some tricks that we'll need to turn into a proper wrapper (I think `wrapCC` could be made to work with some slight modifications). ~~I haven't figured out sycl just yet.~~ SYCL also seems to work.
The exact wrapping I'm still unsure about.
