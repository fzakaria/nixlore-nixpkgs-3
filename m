From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nyancat: init at 1.5.2
Date: Mon, 13 May 2019 23:35:38 +0000
Message-ID: <61356.rc283576850@nixpkgs.nixlore.dev>
In-Reply-To: <61356.patch.4f3012ee355c@nixpkgs.nixlore.dev>
References: <61356@nixpkgs.nixlore.dev> <61356.patch.4f3012ee355c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61356#discussion_r283576850
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nyancat/default.nix b/pkgs/tools/misc/nyancat/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  name = "nyancat-${version}";
> +  version = "1.5.2";
> +
> +  src = fetchurl {
> +    url = "https://github.com/klange/nyancat/archive/${version}.tar.gz";

You should use `fetchFromGitHub` instead
