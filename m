From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.26.2 -> 1.27.0
Date: Thu, 21 Jun 2018 22:27:17 +0000
Message-ID: <42348.rc197295859@nixpkgs.nixlore.dev>
In-Reply-To: <42348.patch.cbdd14bdc8ac@nixpkgs.nixlore.dev>
References: <42348@nixpkgs.nixlore.dev> <42348.patch.cbdd14bdc8ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42348#discussion_r197295859
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/default.nix b/pkgs/development/compilers/rust/default.nix
> @@ -6,19 +6,22 @@
> [...]
>      inherit stdenv llvm targets targetPatches targetToolchains rustPlatform version src;
>  
>      patches = [
>        ./patches/net-tcp-disable-tests.patch
> -      ./patches/stdsimd-disable-doctest.patch
> +
> +      # Re-evaluate if this we need to disable this one
> +      #./patches/stdsimd-disable-doctest.patch

@LnL7 I suppose those will still fail on macOS, can you check this? If this is the case, we need to expand the existing patch, since it now contains more examples.
