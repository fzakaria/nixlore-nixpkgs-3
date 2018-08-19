From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybase: 2.1.0 -> 2.5.0
Date: Sun, 19 Aug 2018 17:52:30 +0000
Message-ID: <44698.rc211110104@nixpkgs.nixlore.dev>
In-Reply-To: <44698.patch.20edd5691ce8@nixpkgs.nixlore.dev>
References: <44698@nixpkgs.nixlore.dev> <44698.patch.20edd5691ce8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44698#discussion_r211110104
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/keybase/default.nix b/pkgs/tools/security/keybase/default.nix
> @@ -1,8 +1,8 @@
> -{ stdenv, buildGoPackage, fetchFromGitHub }:
> +{ stdenv, lib, buildGoPackage, fetchFromGitHub, darwin.apple_sdk.frameworks.AVFoundation ? null }:

Oh but this is not even valid syntax. You should've noticed this locally already. Look at the file @xeji linked and replicate that in `all-packages.nix`, then this line here should just be `AVFoundation ? null`
