From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Sage on nixos
Date: Thu, 28 Jun 2018 17:08:28 +0000
Message-ID: <39981.rc198916815@nixpkgs.nixlore.dev>
In-Reply-To: <39981.patch.17e6b391eb6b@nixpkgs.nixlore.dev>
References: <39981@nixpkgs.nixlore.dev> <39981.patch.17e6b391eb6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39981#discussion_r198916815
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/sage-with-env.nix b/pkgs/applications/science/math/sage/sage-with-env.nix
> @@ -0,0 +1,129 @@
> [...]
> +    flintqs
> +    ntl
> +    ecm
> +  ];
> +
> +  # remove python prefix, replace "-" in the name by "_", apply patch_names
> +  # python2.7-some-pkg-1.0 -> some_pkg-1.0
> +  pkg_to_spkg_name = pkg: patch_names: let

Most Python packages nowadays have a `pname` attribute. The plan is to make this mandatory.
