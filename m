From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gwyddion: support darwin
Date: Wed, 01 Apr 2020 07:47:49 +0000
Message-ID: <83914.rc401418437@nixpkgs.nixlore.dev>
In-Reply-To: <83914.patch.cacbbe92bf7c@nixpkgs.nixlore.dev>
References: <83914@nixpkgs.nixlore.dev> <83914.patch.cacbbe92bf7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83914#discussion_r401418437
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/gwyddion/default.nix b/pkgs/applications/science/chemistry/gwyddion/default.nix
> @@ -10,7 +10,7 @@
>    libxsltSupport ? true, libxslt ? null,
>    fitsSupport ? true, cfitsio ? null,
>    zlibSupport ? true, zlib ? null,
> -  libuniqueSupport ? true, libunique ? null,
> +  libuniqueSupport ? !stdenv.isDarwin, libunique ? null,

If it builds on darwin, let's just add darwin to `libunique.meta.platforms`.
