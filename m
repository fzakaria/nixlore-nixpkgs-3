From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite-analyzer: Fix to be in sync with sqlite.
Date: Sat, 11 Jan 2020 10:53:32 +0000
Message-ID: <77508.rc365514233@nixpkgs.nixlore.dev>
In-Reply-To: <77508.patch.d85f73417160@nixpkgs.nixlore.dev>
References: <77508@nixpkgs.nixlore.dev> <77508.patch.d85f73417160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77508#discussion_r365514233
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sqlite/analyzer.nix b/pkgs/development/libraries/sqlite/analyzer.nix
> @@ -6,11 +6,11 @@ in
>  
>  stdenv.mkDerivation rec {
>    pname = "sqlite-analyzer";
> -  version = "3.30.0";
> +  version = "3.30.1";
>  
>    src = assert version == sqlite.version; fetchurl {

Would it make sense to use `inherit (sqlite) version src;` instead? And adding a comment to the top of sqlite file to make sure the analyzer builds and to `passthru.tests`?
