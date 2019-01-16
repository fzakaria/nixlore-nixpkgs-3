From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oraclejdk: 8.191 -> 8.201; no longer depend on requireFile
Date: Wed, 16 Jan 2019 12:49:40 +0000
Message-ID: <54044.rc248267813@nixpkgs.nixlore.dev>
In-Reply-To: <54044.patch.1dc706f0601c@nixpkgs.nixlore.dev>
References: <54044@nixpkgs.nixlore.dev> <54044.patch.1dc706f0601c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54044#discussion_r248267813
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/oraclejdk/jdk-linux-base.nix b/pkgs/development/compilers/oraclejdk/jdk-linux-base.nix
> @@ -67,19 +77,23 @@ let
> [...]
> +      x86_64-linux  = "linux-x64";
> +      armv7l-linux  = "linux-arm32-vfp-hflt";
> +      aarch64-linux = "linux-arm64-vfp-hflt";
>      }.${stdenv.hostPlatform.system};
> -    url = downloadUrl;
> -    sha256 = sha256.${stdenv.hostPlatform.system};
> +  in fetchurl {
> +   url = "http://download.oracle.com/otn-pub/java/jdk/${productVersion}u${patchVersion}-b${buildVersion}/${releaseToken}/jdk-${productVersion}u${patchVersion}-${platformName}.tar.gz";

is there some documentation explaining what oracle means for all these variables, maybe somewhere on their website?
