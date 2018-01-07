From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Low-impact cross fixes
Date: Sun, 07 Jan 2018 15:30:45 +0000
Message-ID: <33474.rc160052500@nixpkgs.nixlore.dev>
In-Reply-To: <33474.patch.4dcb11c641cb@nixpkgs.nixlore.dev>
References: <33474@nixpkgs.nixlore.dev> <33474.patch.4dcb11c641cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33474#discussion_r160052500
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/xz/default.nix b/pkgs/tools/compression/xz/default.nix
> @@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "bin" "dev" "out" "man" "doc" ];
>  
> -  doCheck = true;
> +  doCheck = stdenv.hostPlatform == stdenv.buildPlatform;

Ditto.
