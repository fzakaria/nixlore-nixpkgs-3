From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netbsd.mkDerivation: fix darwin build
Date: Wed, 10 Apr 2019 21:36:35 +0000
Message-ID: <59278.rc274174415@nixpkgs.nixlore.dev>
In-Reply-To: <59278.patch.81ab32e510fc@nixpkgs.nixlore.dev>
References: <59278@nixpkgs.nixlore.dev> <59278.patch.81ab32e510fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59278#discussion_r274174415
X-GitHub-Login: matthewbauer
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

@ericson2314 should cpp be prefixed? I feel like it is one case where we don't want the prefixed one. Everyone target could use the same cpp.
