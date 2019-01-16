From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oraclejdk: 8.191 -> 8.201; no longer depend on requireFile
Date: Wed, 16 Jan 2019 20:45:07 +0000
Message-ID: <54044.rc248443750@nixpkgs.nixlore.dev>
In-Reply-To: <54044.rc248267813@nixpkgs.nixlore.dev>
References: <54044@nixpkgs.nixlore.dev> <54044.rc248267813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54044#discussion_r248443750
X-GitHub-Login: Mic92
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

Ok. Got it. I am not sure if the release token can different between cpu and psu releases. I am also don't know, where I can even get either of these releases. That's why I put this into an external variable.
