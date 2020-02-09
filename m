From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefoxPackages.*: remove unsupported packages, clean up derivation
Date: Sun, 09 Feb 2020 13:26:10 +0000
Message-ID: <79115.rc376783841@nixpkgs.nixlore.dev>
In-Reply-To: <79115.rc375272799@nixpkgs.nixlore.dev>
References: <79115@nixpkgs.nixlore.dev> <79115.rc375272799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79115#discussion_r376783841
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -355,10 +296,9 @@ stdenv.mkDerivation (rec {
>    '';
>  
>    passthru = {
> -    inherit version updateScript;
> +    inherit updateScript;
> +    version = ffversion;

Clearly @oxij has opinions about this point. I am fine with leaving it in here. I asked for opinions for a reason.

Maybe we should indeed revert this, if only, to show good intend and not cause further harm. After all it doesn't really mean much to me (at least).
