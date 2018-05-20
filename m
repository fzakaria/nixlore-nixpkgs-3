From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: 2017 -> 2017-final
Date: Sun, 20 May 2018 22:32:04 +0000
Message-ID: <40826.rc189472467@nixpkgs.nixlore.dev>
In-Reply-To: <40826.patch.c9d55ae42600@nixpkgs.nixlore.dev>
References: <40826@nixpkgs.nixlore.dev> <40826.patch.c9d55ae42600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40826#discussion_r189472467
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
> @@ -309,6 +309,10 @@ xindy = stdenv.mkDerivation {
>    name = "texlive-xindy.bin-${version}";
>  
>    inherit (common) src;
> +
> +  # If unset, xindy will try to mkdir /homeless-shelter
> +  HOME = "/tmp/homeless-shelter";

I'm not sure if this is sandbox-friendly. Perhaps it would be better to patch the build scripts to not do the funny business.
