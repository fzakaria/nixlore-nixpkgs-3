From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl: enable Kerberos in non-fetchurl builds
Date: Mon, 16 Oct 2017 15:38:09 +0000
Message-ID: <29785.rc144883800@nixpkgs.nixlore.dev>
In-Reply-To: <29785.rc144725045@nixpkgs.nixlore.dev>
References: <29785@nixpkgs.nixlore.dev> <29785.rc144725045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29785#discussion_r144883800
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

The other issue (kind of the same issue) is that if we add Kerberos support to the curl used in fetchurl, those Kerberos dependencies need to use fetchurlboot when building or there will be a circular dependency. Right?

I can do that (change them to use fetchurlboot) if that is desired.
