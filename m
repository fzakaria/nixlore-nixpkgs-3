From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Yade: init at 2017.01a
Date: Fri, 16 Jun 2017 22:34:47 +0000
Message-ID: <26651.rc122545892@nixpkgs.nixlore.dev>
In-Reply-To: <26651.patch.09fbc3574391@nixpkgs.nixlore.dev>
References: <26651@nixpkgs.nixlore.dev> <26651.patch.09fbc3574391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26651#discussion_r122545892
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/yade/default.nix b/pkgs/applications/science/physics/yade/default.nix
> @@ -0,0 +1,121 @@
> [...]
> +
> +  pythonPackages = python27Packages;
> +
> +    minieigen = pythonPackages.buildPythonPackage rec {
> +      name = "minieigen";
> +
> +      src = pkgs.fetchurl {
> +        url = "https://github.com/eudoxos/minieigen/archive/master.zip";

This is not a stable url. Either refer to a commit or a release. Also use `fetchFromGitHub`.
