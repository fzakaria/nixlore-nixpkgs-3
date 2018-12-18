From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] podman: init at 1.0.0
Date: Tue, 18 Dec 2018 09:39:22 +0000
Message-ID: <51627.rc242464681@nixpkgs.nixlore.dev>
In-Reply-To: <51627.patch.b5eda4cccc2d@nixpkgs.nixlore.dev>
References: <51627@nixpkgs.nixlore.dev> <51627.patch.b5eda4cccc2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51627#discussion_r242464681
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/podman/conmon.nix b/pkgs/applications/virtualization/podman/conmon.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, lib, fetchFromGitHub, pkgconfig, glib }:
> +
> +with lib;
> +
> +stdenv.mkDerivation rec {

~~Please use here `buildGoPackage` otherwise the result will depend on the go compiler.
You can still overwrite the build phase if needed.~~ this one is ok.
