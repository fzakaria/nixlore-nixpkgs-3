From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluespec: init at unstable-2020.02.07
Date: Sat, 08 Feb 2020 20:07:37 +0000
Message-ID: <79468.rc376731026@nixpkgs.nixlore.dev>
In-Reply-To: <79468.rc376646979@nixpkgs.nixlore.dev>
References: <79468@nixpkgs.nixlore.dev> <79468.rc376646979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79468#discussion_r376731026
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7787,6 +7787,8 @@ in
>  
>    binaryen = callPackage ../development/compilers/binaryen { };
>  
> +  bluespec-bsc = callPackage ../development/compilers/bluespec-bsc { };

Yeah, I understand this feeling. Bluespec Inc has always been very forward about allowing people to re-implement the language and even tried to donate it to the SystemVerilog standards committee. So yes you're entirely correct, it's the language name not the name of the compiler project. So, my logic is very trivial and stupid and boils down to: it looks better all around, and I doubt we'll have any competition come along soon considering it's difficult enough to implement. :P

Really the compiler would need some kind of different "working project name" I feel. The only reason `bsc` doesn't work is just because, it's a little too short IMO, though I could be convinced otherwise. Here's a hypothetical: if there wasn't all of `haskellPackages`, and we *only* had a GHC package available, what would the name of that expression be? `ghc` is just as short/cryptic, but does not seem inscrutable at all in contrast. So the argument is a bit flimsy, familiarity with the name is a big part. Maybe they're *both* cryptic, or they're *both* fine names, I'm not sure.

So I think it really just boils down to making the expression discover-able and natural for users who want it, and I think `bluespec` does that well enough without being overly specific or whatever, without anything else making the name difficult to find/remember.
