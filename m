From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonobuoy: init at 0.15.0
Date: Sat, 06 Jul 2019 14:27:10 +0000
Message-ID: <63970.rc300832874@nixpkgs.nixlore.dev>
In-Reply-To: <63970.patch.0d8e17f32c30@nixpkgs.nixlore.dev>
References: <63970@nixpkgs.nixlore.dev> <63970.patch.0d8e17f32c30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63970#discussion_r300832874
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/sonobuoy/default.nix b/pkgs/applications/networking/cluster/sonobuoy/default.nix
> @@ -0,0 +1,42 @@
> +{ lib, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {
> +  pname    = "sonobuoy";
> +  version = "0.15.0";
> +  # SHA of ${version} for the tool's help output
> +  rev     = "7ad367535a6710802085d41e0dbb53df359b9882";

Put it in a let statement outside the package. It doesn't need to be an attribute of the package.
