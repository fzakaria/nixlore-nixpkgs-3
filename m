From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: Remove some crossAttrs
Date: Wed, 25 Jul 2018 07:56:36 +0000
Message-ID: <44065.rc205014394@nixpkgs.nixlore.dev>
In-Reply-To: <44065.patch.40c33cbd4e07@nixpkgs.nixlore.dev>
References: <44065@nixpkgs.nixlore.dev> <44065.patch.40c33cbd4e07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44065#discussion_r205014394
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nlohmann_json/default.nix b/pkgs/development/libraries/nlohmann_json/default.nix
> @@ -15,17 +15,16 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ cmake ];
>  
> -  doCheck = true;
> +  doCheck = stdenv.buildPlatform == stdenv.hostPlatform;

That's redundant.
