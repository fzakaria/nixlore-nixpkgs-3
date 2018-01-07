From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Low-impact cross fixes, batch 2
Date: Sun, 07 Jan 2018 16:56:25 +0000
Message-ID: <33480.rc160054546@nixpkgs.nixlore.dev>
In-Reply-To: <33480.rc160052565@nixpkgs.nixlore.dev>
References: <33480@nixpkgs.nixlore.dev> <33480.rc160052565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33480#discussion_r160054546
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pixman/default.nix b/pkgs/development/libraries/pixman/default.nix
> @@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
>  
>    configureFlags = stdenv.lib.optional stdenv.isArm "--disable-arm-iwmmxt";
>  
> -  doCheck = true;
> +  doCheck = stdenv.hostPlatform == stdenv.buildPlatform;

Should it? It's not clear to me that `stdenv` should dictate this.
