From: "czyzykowski" <czyzykowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v8: fixes darwin build
Date: Tue, 16 May 2017 20:24:39 +0000
Message-ID: <25837.rc116848202@nixpkgs.nixlore.dev>
In-Reply-To: <25837.rc116847421@nixpkgs.nixlore.dev>
References: <25837@nixpkgs.nixlore.dev> <25837.rc116847421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25837#discussion_r116848202
X-GitHub-Login: czyzykowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/v8/default.nix b/pkgs/development/libraries/v8/default.nix
> @@ -152,12 +152,13 @@ stdenv.mkDerivation rec {
> [...]
> +  buildInputs = [ readline python icu patchelf ]
> +  ++ stdenv.lib.optionals stdenv.isDarwin [ libtool ];
>  
>    NIX_CFLAGS_COMPILE = "-Wno-error=strict-overflow";
>  
>    buildFlags = [
> -    "LINK=g++"
> +    (if clangFlag == "1" then "LINK=clang++" else "LINK=g++")

I'll try that.
