From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Mon, 26 Jun 2017 20:36:22 +0000
Message-ID: <26805.rc124113860@nixpkgs.nixlore.dev>
In-Reply-To: <26805.rc124078174@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev> <26805.rc124078174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r124113860
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mpg123/default.nix b/pkgs/applications/audio/mpg123/default.nix
> @@ -1,6 +1,6 @@
>  { stdenv
>  , fetchurl, alsaLib
> -, buildPlatform, hostPlatform
> +, hostPlatform

@Ericson2314 ```Tools like LLVM that don't need up-front target platforms can safely ignore it like normal packages, and it will do no harm.```. It can safely ignore it and it won't do harm? That's overly safe! Please, remove the ", and it will do no harm" part.
