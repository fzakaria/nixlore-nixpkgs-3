From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aspell: added new patch data-dirs-from-nix-profiles.patch
Date: Mon, 09 Oct 2017 17:46:18 +0000
Message-ID: <30234.rc143534858@nixpkgs.nixlore.dev>
In-Reply-To: <30234.rc143518750@nixpkgs.nixlore.dev>
References: <30234@nixpkgs.nixlore.dev> <30234.rc143518750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30234#discussion_r143534858
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aspell/default.nix b/pkgs/development/libraries/aspell/default.nix
> @@ -10,6 +10,7 @@ stdenv.mkDerivation rec {
> 
>    patchPhase = ''
>      patch interfaces/cc/aspell.h < ${./clang.patch}
> +    patch -p1 < ${./data-dirs-from-nix-profiles.patch}

> For build-time purity, I agree. For run-time purity, I think it's a bit of a gray area. Taking this purity argument to the extreme would be that e.g. "bash" on NixOS would not see "git" unless you have a "bash = bashWithPackages [ git ]" thing. And I don't think we want that :-)

That's an impurity that exists by default, and one which is quite useful. Yet, if you want to, you could prevent it by creating a `buildEnv` and creating wrappers setting e.g `PATH`. 

In this case, the impurity can also be useful, however it is now forced, thus requiring a wrapper unsetting `NIX_PROFILES`.

If I wanted these kind of impurities, I could have stayed with Debian or any other distro.
