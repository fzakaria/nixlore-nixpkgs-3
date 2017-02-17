From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rawtherapee: 5.0-r1 -> 5.0-r1 with gtk3 support
Date: Fri, 17 Feb 2017 20:11:42 +0000
Message-ID: <22911.rc101838321@nixpkgs.nixlore.dev>
In-Reply-To: <22911.patch.f067356401e0@nixpkgs.nixlore.dev>
References: <22911@nixpkgs.nixlore.dev> <22911.patch.f067356401e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22911#discussion_r101838321
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/rawtherapee/default.nix b/pkgs/applications/graphics/rawtherapee/default.nix
> @@ -3,13 +3,13 @@
>  }:
>  
>  stdenv.mkDerivation rec {
> -  version = "5.0-r1";
> +  version = "5.0-r1-gtk2";

I'm not sure if that's a good idea. `builtins.versionCompare "5.0-r1-gtk2" "5.0-r1"` says the `gtk2` version is greater. This will break `nix-env -u` when the suffix is removed at some point.
