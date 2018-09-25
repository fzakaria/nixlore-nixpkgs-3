From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podofo: fix library linkage on Darwin
Date: Tue, 25 Sep 2018 18:35:53 +0000
Message-ID: <47214.rc220307218@nixpkgs.nixlore.dev>
In-Reply-To: <47214.patch.4cec97631161@nixpkgs.nixlore.dev>
References: <47214@nixpkgs.nixlore.dev> <47214.patch.4cec97631161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47214#discussion_r220307218
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/podofo/default.nix b/pkgs/development/libraries/podofo/default.nix
> @@ -30,6 +31,12 @@ stdenv.mkDerivation rec {
>  
>    cmakeFlags = "-DPODOFO_BUILD_SHARED=ON -DPODOFO_BUILD_STATIC=OFF";
>  
> +  postFixup = if stdenv.isDarwin then ''

nitpick, use `stdenv.lib.optionalString` instead of an if statement.
