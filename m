From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pet: init at 0.3.2
Date: Tue, 24 Jul 2018 14:23:52 +0000
Message-ID: <44033.rc204776875@nixpkgs.nixlore.dev>
In-Reply-To: <44033.patch.7a88b5baf667@nixpkgs.nixlore.dev>
References: <44033@nixpkgs.nixlore.dev> <44033.patch.7a88b5baf667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44033#discussion_r204776875
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pet/default.nix b/pkgs/development/tools/pet/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +buildGoPackage rec {
> +  name = "pet-${version}";
> +  version = "0.3.2";
> +
> +  goPackagePath = "github.com/knqyf263/pet";
> +
> +  src = fetchurl {

Please use `fetchFromGitHub` instead of `fetchurl` because it relies on the hash of the contents of the repository instead of the hash of a tarball, and it would allow us to fix all GitHub src fetchers, if GitHub changes something about how it works.
