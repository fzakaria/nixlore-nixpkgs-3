From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: fix build with poppler-0.83
Date: Wed, 04 Dec 2019 00:42:53 +0000
Message-ID: <74955.rc353498279@nixpkgs.nixlore.dev>
In-Reply-To: <74955.patch.7f1bf286dc78@nixpkgs.nixlore.dev>
References: <74955@nixpkgs.nixlore.dev> <74955.patch.7f1bf286dc78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74955#discussion_r353498279
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
> @@ -73,6 +73,7 @@ in stdenv.mkDerivation rec {
>  
>    patches = [
>      ./xdg-open-brief.patch
> +    ./poppler-0.82.patch

Please use `fetchpatch`.
