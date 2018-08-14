From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symmetrica: Add darwin support
Date: Tue, 14 Aug 2018 12:03:12 +0000
Message-ID: <45011.rc209924558@nixpkgs.nixlore.dev>
In-Reply-To: <45011.patch.8ae47fa81a1b@nixpkgs.nixlore.dev>
References: <45011@nixpkgs.nixlore.dev> <45011.patch.8ae47fa81a1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45011#discussion_r209924558
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/symmetrica/default.nix b/pkgs/applications/science/math/symmetrica/default.nix
> @@ -34,13 +29,34 @@ stdenv.mkDerivation rec {
>          url = "https://git.sagemath.org/sage.git/plain/build/pkgs/symmetrica/patches/int32.patch?id=07d6c37d18811e2b377a9689790a7c5e24da16ba";
>          sha256 = "0p33c85ck4kd453z687ni4bdcqr1pqx2756j7aq11bf63vjz4cyz";
>        })
> +
> +      (fetchpatch {
> +        url = "https://git.sagemath.org/sage.git/plain/build/pkgs/symmetrica/patches/return_values.patch";

Can you use a commit instead of master to load this patch to avoid breakages if the source gets an update?
