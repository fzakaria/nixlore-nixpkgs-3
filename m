From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix magic-wormhole
Date: Mon, 04 Sep 2017 06:53:57 +0000
Message-ID: <28947.rc136754088@nixpkgs.nixlore.dev>
In-Reply-To: <28947.patch.38e62a622df6@nixpkgs.nixlore.dev>
References: <28947@nixpkgs.nixlore.dev> <28947.patch.38e62a622df6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28947#discussion_r136754088
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/txtorcon/default.nix b/pkgs/development/python-modules/txtorcon/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    inherit pname version;
> +    sha256 = "1za4qag4g2lbw695v4ssxqc2aspdyknnbn2diylwg8q9g5k9cczp";
> +  };
> +
> +  # ipaddress isn't required for Python 3 although it's in requirements.txt.
> +  # Because ipaddress doesn't install on Python 3, remove the requirement so the
> +  # installation of this package doesn't fail on Python 3.
> +  patchPhase = "" + lib.optionalString isPy3k ''

postPatch
