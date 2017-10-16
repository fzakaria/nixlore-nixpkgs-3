From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl: enable Kerberos in non-fetchurl builds
Date: Mon, 16 Oct 2017 13:58:14 +0000
Message-ID: <29785.rc144853963@nixpkgs.nixlore.dev>
In-Reply-To: <29785.rc144725045@nixpkgs.nixlore.dev>
References: <29785@nixpkgs.nixlore.dev> <29785.rc144725045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29785#discussion_r144853963
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -179,7 +179,8 @@ with pkgs;
>  
>    # `fetchurl' downloads a file from the network.
>    fetchurl = import ../build-support/fetchurl {
> -    inherit curl stdenv;
> +    inherit stdenv;
> +    curl = curl.override { gssSupport = false; };

I'm a little worried about putting it in "curl" because it grows the Nix closure. If I make a different version for just "fetchurl", I guess I don't have that problem? I don't want to put it in "curlFull", though, because curlFull isn't used when when derivations want to compile against libcurl.

What I think we should probably be doing is have a "curlBasic" version which is used by fetchurl and other things in the closure of Nix. And then make normal "curl" be "curlFull". Either we should do that, or do this.
