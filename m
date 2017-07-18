From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Tue, 18 Jul 2017 00:05:30 +0000
Message-ID: <26805.rc127856435@nixpkgs.nixlore.dev>
In-Reply-To: <26805.r50479735@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev> <26805.r50479735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r127856435
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
> @@ -41,86 +41,57 @@ let
> [...]
> -             "";
> +  cflags = concatStringsSep " "
> +    (optional (enablePIC) "-fPIC" ++
> +     optional (enableExceptions) "-fexceptions");
> +
> +  cxxflags = optionalString (enablePIC) "-fPIC";
> +
> +  linkflags = optionalString (enablePIC) "-fPIC";

The whole pic handling can be removed, as it is enabled by default by the compiler hardening in cc-wrapper.
