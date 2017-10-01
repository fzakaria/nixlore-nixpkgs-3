From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kore: init at 2.0.0
Date: Sun, 01 Oct 2017 17:00:49 +0000
Message-ID: <29989.rc142034849@nixpkgs.nixlore.dev>
In-Reply-To: <29989.patch.717e6ac0c55a@nixpkgs.nixlore.dev>
References: <29989@nixpkgs.nixlore.dev> <29989.patch.717e6ac0c55a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29989#discussion_r142034849
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/kore/default.nix b/pkgs/development/web/kore/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, callPackage, openssl }:
> +
> +let
> +  source = callPackage ./source.nix { };

Why did you put the source in a separate file? Generally this is only accepted when it must be updated by tools that cannot update `default.nix`.
