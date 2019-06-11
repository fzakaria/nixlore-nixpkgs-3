From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qtikz: unstable-20161122 -> 0.12
Date: Tue, 11 Jun 2019 11:15:15 +0000
Message-ID: <62733.rc292402465@nixpkgs.nixlore.dev>
In-Reply-To: <62733.rc291359936@nixpkgs.nixlore.dev>
References: <62733@nixpkgs.nixlore.dev> <62733.rc291359936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62733#discussion_r292402465
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ktikz/default.nix b/pkgs/applications/graphics/ktikz/default.nix
> @@ -1,70 +1,58 @@
> [...]
>    meta = with stdenv.lib; {
>      description = "Editor for the TikZ language";
> +    homepage = "https://github.com/fhackenberger/ktikz";
>      license = licenses.gpl2;
>      platforms = platforms.linux;
>      maintainers = [ maintainers.layus ];
> +    longDescription = ''
> +      You will also need a working *tex installation in your PATH, containing at least `preview` and `pgf`.

I don't fully understand how texlive works in nixos but it is my understanding that adding a minimal texlive to this package wouldn't interfere much / increase store size  if the user had a bigger/different texlive installed. If that is the case it would surely be worth including this minimal texlive and using makeWrapper to include it in the path. Apologies if my rambling doesn't make a lot of sense
