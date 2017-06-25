From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Sun, 25 Jun 2017 15:51:22 +0000
Message-ID: <26805.rc123902143@nixpkgs.nixlore.dev>
In-Reply-To: <26805.rc123893022@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev> <26805.rc123893022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r123902143
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/unzip/default.nix b/pkgs/tools/archivers/unzip/default.nix
> @@ -23,13 +22,13 @@ stdenv.mkDerivation {
>      ./CVE-2015-7697.diff
>      ./CVE-2014-9913.patch
>      ./CVE-2016-9844.patch
> +    ./cross-cc.patch;

Actually it is. I changed makefile to only define the c compiler as a fallback: `CC ?= cc`. What I can do is give the patch a better name :)
