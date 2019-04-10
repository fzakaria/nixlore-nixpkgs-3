From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netbsd.mkDerivation: fix darwin build
Date: Wed, 10 Apr 2019 22:17:17 +0000
Message-ID: <59278.rc274185800@nixpkgs.nixlore.dev>
In-Reply-To: <59278.rc274174415@nixpkgs.nixlore.dev>
References: <59278@nixpkgs.nixlore.dev> <59278.rc274174415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59278#discussion_r274185800
X-GitHub-Login: veprbl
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

I don't know much about cross stuff, but I think cpp knows about the target to be able to define macros like `__i386__` and such (e.g. https://github.com/openbsd/src/blob/master/libexec/tradcpp/config.h)
