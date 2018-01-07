From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Low-impact cross fixes, batch 2
Date: Sun, 07 Jan 2018 15:34:19 +0000
Message-ID: <33480.rc160052611@nixpkgs.nixlore.dev>
In-Reply-To: <33480.patch.9f064ccec6b0@nixpkgs.nixlore.dev>
References: <33480@nixpkgs.nixlore.dev> <33480.patch.9f064ccec6b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33480#discussion_r160052611
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/generic/default.nix b/pkgs/development/perl-modules/generic/default.nix
> @@ -2,11 +2,12 @@ perl:
> [...]
>  
> -perl.stdenv.mkDerivation (
> +with perl.stdenv;
> +mkDerivation (
>    {
>      outputs = [ "out" "devdoc" ];
>  
> -    doCheck = true;

Again for stdenv to handle.
