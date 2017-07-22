From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnss-sdr: init at 0.0.9 (and patch armadillo's buildInputs)
Date: Sat, 22 Jul 2017 07:17:55 +0000
Message-ID: <27505.rc128891644@nixpkgs.nixlore.dev>
In-Reply-To: <27505.patch.22292c0462f2@nixpkgs.nixlore.dev>
References: <27505@nixpkgs.nixlore.dev> <27505.patch.22292c0462f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27505#discussion_r128891644
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gnss-sdr/default.nix b/pkgs/applications/misc/gnss-sdr/default.nix
> @@ -0,0 +1,61 @@
> +{ stdenv, fetchFromGitHub
> +, armadillo
> +, blas

I'm a little skeptical if including `blas` and `lapack` as buildInputs is correct. `armadillo` links to a different BLAS version (our `openblasCompat`). I suspect that they should be purged.
