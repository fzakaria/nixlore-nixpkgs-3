From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Enh/boost with numpy extension
Date: Thu, 07 Dec 2017 16:20:49 +0000
Message-ID: <32414.rc155569086@nixpkgs.nixlore.dev>
In-Reply-To: <32414.r81909903@nixpkgs.nixlore.dev>
References: <32414@nixpkgs.nixlore.dev> <32414.r81909903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32414#discussion_r155569086
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/antimony/default.nix b/pkgs/applications/graphics/antimony/default.nix
> @@ -23,7 +23,7 @@ in
>      '';
>  
>      buildInputs = [
> -      libpng python3 (boost.override { python = python3; })
> +      libpng python3Packages.python python3Packages.boost

use python3.pkgs.python and python3.pkgs.boost. No need to make the change everywhere.
