From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Low-impact cross fixes, batch 2
Date: Sun, 07 Jan 2018 15:32:56 +0000
Message-ID: <33480.rc160052565@nixpkgs.nixlore.dev>
In-Reply-To: <33480.patch.df7d697dd3e8@nixpkgs.nixlore.dev>
References: <33480@nixpkgs.nixlore.dev> <33480.patch.df7d697dd3e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33480#discussion_r160052565
X-GitHub-Login: dezgeg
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

Again stdenv should be changed to cope with this.
