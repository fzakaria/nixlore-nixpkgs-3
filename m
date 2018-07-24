From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ecr-credential-helper: init at 0.1.0
Date: Tue, 24 Jul 2018 14:12:24 +0000
Message-ID: <44050.rc204771847@nixpkgs.nixlore.dev>
In-Reply-To: <44050.patch.1b25e6a82462@nixpkgs.nixlore.dev>
References: <44050@nixpkgs.nixlore.dev> <44050.patch.1b25e6a82462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44050#discussion_r204771847
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/amazon-ecr-credential-helper/default.nix b/pkgs/tools/admin/amazon-ecr-credential-helper/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +buildGoPackage rec {
> +  name = "amazon-ecr-credential-helper-${version}";
> +  version = "0.1.0";
> +
> +  goPackagePath = "github.com/awslabs/amazon-ecr-credential-helper";
> +
> +  src = fetchurl {

Please use `fetchFromGitHub` instead of `fetchurl` because it relies on the hash of the contents of the repository instead of the hash of a tarball, and it would allow us to fix all GitHub src fetchers, if GitHub changes something about how it works.
