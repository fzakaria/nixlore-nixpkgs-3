From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geos: disable failing test on darwin
Date: Wed, 30 Dec 2026 18:00:04 +0000
Message-ID: <609501.rc5101313710@nixpkgs.nixlore.dev>
In-Reply-To: <609501.patch.e9e7e1f88a0c@nixpkgs.nixlore.dev>
References: <609501@nixpkgs.nixlore.dev> <609501.patch.e9e7e1f88a0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609501#discussion_r5101313710
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230180004.pSvushGM3fK_jNNhZkymJZgjP5QGYIg1x9XmVbgsmiA@z>

> diff --git a/pkgs/by-name/ge/geos/package.nix b/pkgs/by-name/ge/geos/package.nix
> @@ -25,6 +25,13 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    doCheck = true;
>  
> +  checkFlags =

if you do `${"checkFlags" if stdenv.hostPlatform.isDarwin else null} = [ ... ];`, that'll avoid rebuilds on linux and we can send this straight to master (since it's already broken on darwin), we can just ignore the ci review
