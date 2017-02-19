From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] afio: init at 2.5.1
Date: Sun, 19 Feb 2017 00:40:32 +0000
Message-ID: <22812.rc101905965@nixpkgs.nixlore.dev>
In-Reply-To: <22812.patch.b4e9bcfc12cb@nixpkgs.nixlore.dev>
References: <22812@nixpkgs.nixlore.dev> <22812.patch.b4e9bcfc12cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22812#discussion_r101905965
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/afio/default.nix b/pkgs/tools/archivers/afio/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, fetchurl } :
> +
> +stdenv.mkDerivation rec {
> +  version = "2.5.1";
> +  name = "afio";

The version needs to be a part of `name`, as in `name = "afio-${version}"`; the attribute itself currently holds no special meaning.
