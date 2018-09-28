From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-env: init at 0.4
Date: Fri, 28 Sep 2018 07:20:33 +0000
Message-ID: <47414.rc221161325@nixpkgs.nixlore.dev>
In-Reply-To: <47414.patch.1d8aa4089878@nixpkgs.nixlore.dev>
References: <47414@nixpkgs.nixlore.dev> <47414.patch.1d8aa4089878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47414#discussion_r221161325
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/aws-env/default.nix b/pkgs/tools/admin/aws-env/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +buildGoPackage rec {
> +  name = "aws-env-${version}";
> +  version = "0.4";
> +  rev = "82c83402547c73a63bc478af08b156da1ba363e6";
> +
> +  goPackagePath = "github.com/Droplr/aws-env";
> +
> +  src = fetchgit {

It would be preferable to use `fetchFromGitHub` here, so that a flat tarball of the relevant commit is fetched rather than the full git history.
