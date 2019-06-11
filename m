From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qtikz: unstable-20161122 -> 0.12
Date: Tue, 11 Jun 2019 12:31:34 +0000
Message-ID: <62733.rc292428765@nixpkgs.nixlore.dev>
In-Reply-To: <62733.rc291359936@nixpkgs.nixlore.dev>
References: <62733@nixpkgs.nixlore.dev> <62733.rc291359936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62733#discussion_r292428765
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

I feel the ideal is to somehow use a "union" of a minimal tex needed for this to work and the current environment tex though I don't think this is possible
