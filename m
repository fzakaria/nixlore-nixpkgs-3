From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ocrmypdf: init
Date: Fri, 02 Aug 2019 08:10:22 +0000
Message-ID: <65775.rc310025205@nixpkgs.nixlore.dev>
In-Reply-To: <65775.patch.6fcb265e6351@nixpkgs.nixlore.dev>
References: <65775@nixpkgs.nixlore.dev> <65775.patch.6fcb265e6351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65775#discussion_r310025205
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pikepdf/default.nix b/pkgs/development/python-modules/pikepdf/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    inherit pname version;
> +    sha256 = "14b36r6h3088z2sxp2pqvm171js53hz53mwm1g52iadignjnp0my";
> +  };
> +
> +  buildInputs = [
> +    pybind11
> +    qpdf
> +    setuptools_scm

`setuptools*` are `nativeBuildInputs`. `pybind` belongs in `buildInputs`, don't know about `qpdf`.
