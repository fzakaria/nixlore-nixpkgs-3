From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] init a collection of bioinformatics tools
Date: Tue, 07 Mar 2017 23:24:22 +0000
Message-ID: <23585.rc104807227@nixpkgs.nixlore.dev>
In-Reply-To: <23585.rc104792404@nixpkgs.nixlore.dev>
References: <23585@nixpkgs.nixlore.dev> <23585.rc104792404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23585#discussion_r104807227
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/platypus/default.nix b/pkgs/applications/science/biology/platypus/default.nix
> @@ -0,0 +1,38 @@
> +{stdenv, fetchFromGitHub, python27, htslib, zlib, makeWrapper}:
> +
> +let python = python27.withPackages (ps: with ps; [ cython ]);
> +
> +in stdenv.mkDerivation rec {
> +  name = "platypus-${version}";
> +  version = "git-2017-03-07";

Thanks for the feedback, I have fixed the naming issues.
