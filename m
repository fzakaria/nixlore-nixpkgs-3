From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl: enable Kerberos in non-fetchurl builds
Date: Mon, 16 Oct 2017 14:32:47 +0000
Message-ID: <29785.rc144864047@nixpkgs.nixlore.dev>
In-Reply-To: <29785.rc144725045@nixpkgs.nixlore.dev>
References: <29785@nixpkgs.nixlore.dev> <29785.rc144725045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29785#discussion_r144864047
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

It will blow the closure in general. Curl is used anywhere. By having two version of libcurl it will only become worse.
