From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sumatools: init at 1.0.34
Date: Fri, 29 Mar 2019 13:16:09 +0000
Message-ID: <58534.rc270402930@nixpkgs.nixlore.dev>
In-Reply-To: <58534.patch.90b4796c6079@nixpkgs.nixlore.dev>
References: <58534@nixpkgs.nixlore.dev> <58534.patch.90b4796c6079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58534#discussion_r270402930
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/sumatools/default.nix b/pkgs/applications/science/biology/sumatools/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  # Suma library
> +  sumalibs = stdenv.mkDerivation rec {
> +      version = "1.0.34";
> +      name = "sumalibs";
> +      src = fetchurl {
> +        url = "https://git.metabarcoding.org/obitools/${name}/repository/sumalib_v${version}/archive.tar.gz";
> +        sha256 = "07xk5s0ii1nf97ihryzk22012ichd3w16ccv9c5jpar0g92rn0kx";
> +      };

You should use `fetchFromGitLab` with a custom `domain` (see https://github.com/NixOS/nixpkgs/blob/bad5d145c28db9005d2fa8056ff41a146c0c6bf1/pkgs/applications/backup/deja-dup/default.nix#L12-L18 for example) instead. The straightforward way to download an archive from gitlab instances has proved problematic in the past (see https://github.com/NixOS/nixpkgs/issues/39200)
