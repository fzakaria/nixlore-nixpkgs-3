From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl: enable Kerberos in non-fetchurl builds
Date: Sun, 15 Oct 2017 16:56:23 +0000
Message-ID: <29785.rc144725045@nixpkgs.nixlore.dev>
In-Reply-To: <29785.patch.68432fd1c99f@nixpkgs.nixlore.dev>
References: <29785@nixpkgs.nixlore.dev> <29785.patch.68432fd1c99f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29785#discussion_r144725045
X-GitHub-Login: Mic92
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

I would not make a different version for just `fetchurl`. It is pretty likely that we end up with two different libcurl versions anyway since `curl` is one of the most used library. So either we enable it for curl by default or have `curlFull` as alternative.
