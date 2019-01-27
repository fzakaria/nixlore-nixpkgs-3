From: "mmai" <mmai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] funkwhale: init at 0.20.0
Date: Sun, 27 Jan 2019 12:58:37 +0000
Message-ID: <53416.rc251235303@nixpkgs.nixlore.dev>
In-Reply-To: <53416.rc245867066@nixpkgs.nixlore.dev>
References: <53416@nixpkgs.nixlore.dev> <53416.rc245867066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53416#discussion_r251235303
X-GitHub-Login: mmai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/funkwhale/requirements.nix b/nixos/modules/services/web-apps/funkwhale/requirements.nix
> @@ -0,0 +1,1788 @@
> [...]
> +      };
> +    };
> +
> +
> +
> +    "rsa" = python.mkDerivation {
> +      name = "rsa-4.0";
> +      src = pkgs.fetchurl { url = "https://files.pythonhosted.org/packages/cb/d0/8f99b91432a60ca4b1cd478fd0bdf28c1901c58e3a9f14f4ba3dba86b57f/rsa-4.0.tar.gz"; sha256 = "1a83640640573

I've removed pypi2nix generated file. I've created packages for missing python dependencies when the version needed is the last from pypi. Other dependencies are in the funkwhale.nix file with a comment explaining why I didn't make a independent package.
