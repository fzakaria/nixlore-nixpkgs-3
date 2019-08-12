From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: Make it overridable using `callPackage`
Date: Mon, 12 Aug 2019 04:34:04 +0000
Message-ID: <66503.rc312777950@nixpkgs.nixlore.dev>
In-Reply-To: <66503.rc312771329@nixpkgs.nixlore.dev>
References: <66503@nixpkgs.nixlore.dev> <66503.rc312771329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66503#discussion_r312777950
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -273,7 +273,7 @@ in
>    fetchhg = callPackage ../build-support/fetchhg { };
>  
>    # `fetchurl' downloads a file from the network.
> -  fetchurl = import ../build-support/fetchurl {
> +  fetchurl = callPackage ../build-support/fetchurl {

Awsome, I've applied that, thanks!
