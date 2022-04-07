From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Thu, 07 Apr 2022 19:46:13 +0000
Message-ID: <43795.c1092136474@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-1092136474
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing that would effectively break static linking as it works today, since we assume that the libraries are to be found in `foo.lib or foo.out` in general.

I assume the idea is to install static archives in `static` in addition to dynamic libraries in `lib` for which there's precedent with `glibc`. I guess that would be possible, but I think it'd need extra motivation or we'd just inflate the size of the binary cache for no reason. It would only be possible to use it very manually (by specifying the outputs explicitly) which would be kind of clunky.

In general our notion of platforms is pretty strict — it's either dynamic *or* static (of course some language toolchains like to link their dependencies statically like Go and Haskell); Eventually I feel like we may be forced to devise a way to have both, for cases like Haskell which may want to load dynamic libraries (in TH) despite linking statically.

I guess to respond properly I would need to understand better what this idea envisions exactly?
