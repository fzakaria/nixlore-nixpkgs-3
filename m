From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pscircle: init at v1.0.0
Date: Tue, 03 Jul 2018 02:16:28 +0000
Message-ID: <42870.rc199667071@nixpkgs.nixlore.dev>
In-Reply-To: <42870.patch.60d0e80786e5@nixpkgs.nixlore.dev>
References: <42870@nixpkgs.nixlore.dev> <42870.patch.60d0e80786e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42870#discussion_r199667071
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pscircle/default.nix b/pkgs/os-specific/linux/pscircle/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, meson, pkgconfig, ninja, cairo
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "pscircle-${version}";
> +  version = "1.0.0";
> +
> +  src = fetchGit {

If the build does not require any special git information, it is better to use `fetchFromGitLab`, since that will download the src much more efficiently.
