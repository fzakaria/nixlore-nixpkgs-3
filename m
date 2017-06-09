From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Cygwin fixes
Date: Fri, 09 Jun 2017 14:41:07 +0000
Message-ID: <26021.rc121143221@nixpkgs.nixlore.dev>
In-Reply-To: <26021.patch.3c76cd7626dd@nixpkgs.nixlore.dev>
References: <26021@nixpkgs.nixlore.dev> <26021.patch.3c76cd7626dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26021#discussion_r121143221
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxslt/default.nix b/pkgs/development/libraries/libxslt/default.nix
> @@ -41,6 +41,8 @@ stdenv.mkDerivation rec {
>      moveToOutput lib/python2.7 "$py"
>    '';
>  
> +  makeFlags = optionalString stdenv.isCygwin "LDFLAGS=-no-undefined";

Could this be passed to configure instead? Not sure which is better, but somehow curious.
