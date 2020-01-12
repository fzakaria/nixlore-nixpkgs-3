From: "jpathy" <jpathy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite-analyzer: Fix to be in sync with sqlite.
Date: Sun, 12 Jan 2020 10:55:29 +0000
Message-ID: <77508.rc365574107@nixpkgs.nixlore.dev>
In-Reply-To: <77508.rc365514233@nixpkgs.nixlore.dev>
References: <77508@nixpkgs.nixlore.dev> <77508.rc365514233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77508#discussion_r365574107
X-GitHub-Login: jpathy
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

sqlite `src` doesn't contain the tcl tool. Maybe we should make sqlite `src` the full source zip? Then we can make this change.
