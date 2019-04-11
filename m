From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netbsd.mkDerivation: fix darwin build
Date: Thu, 11 Apr 2019 01:41:07 +0000
Message-ID: <59278.rc274231490@nixpkgs.nixlore.dev>
In-Reply-To: <59278.rc274174415@nixpkgs.nixlore.dev>
References: <59278@nixpkgs.nixlore.dev> <59278.rc274174415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59278#discussion_r274231490
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
> @@ -51,7 +51,7 @@ let
>  
>      AR = "${stdenv'.cc.targetPrefix or ""}ar";
>      CC = "${stdenv'.cc.targetPrefix or ""}cc";
> -    CPP = if (stdenv'.cc.isClang or false) then "clang-cpp" else "cpp";
> +    CPP = "${stdenv'.cc.targetPrefix or ""}cpp";

It's just safer to prefix
