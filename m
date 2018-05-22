From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: 2017 -> 2017-final
Date: Tue, 22 May 2018 21:10:15 +0000
Message-ID: <40826.rc190054211@nixpkgs.nixlore.dev>
In-Reply-To: <40826.rc189472467@nixpkgs.nixlore.dev>
References: <40826@nixpkgs.nixlore.dev> <40826.rc189472467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40826#discussion_r190054211
X-GitHub-Login: lukateras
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

I always do `HOME = ".";` in such cases.
