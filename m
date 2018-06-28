From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Sage on nixos
Date: Thu, 28 Jun 2018 17:03:37 +0000
Message-ID: <39981.rc198915512@nixpkgs.nixlore.dev>
In-Reply-To: <39981.patch.17e6b391eb6b@nixpkgs.nixlore.dev>
References: <39981@nixpkgs.nixlore.dev> <39981.patch.17e6b391eb6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39981#discussion_r198915512
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/pybrial.nix b/pkgs/applications/science/math/sage/pybrial.nix
> @@ -0,0 +1,29 @@
> [...]
> +}:
> +# This has a cyclic dependency with sage. I don't include sage in the
> +# buildInputs and let python figure it out at runtime. Because of this,
> +# I don't include the package in the main nipxkgs tree. It wouldn't be useful
> +# outside of sage anyways (as you could just directly depend on sage and use
> +# it).
> +buildPythonPackage rec {
> +    pname = "pyBRiAl";

2 space indent
