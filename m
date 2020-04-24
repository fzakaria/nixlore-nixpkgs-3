From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] remarkable-mouse: init at 5.2.1
Date: Fri, 24 Apr 2020 11:54:25 +0000
Message-ID: <85899.rc414517265@nixpkgs.nixlore.dev>
In-Reply-To: <85899.patch.92570e6b4c25@nixpkgs.nixlore.dev>
References: <85899@nixpkgs.nixlore.dev> <85899.patch.92570e6b4c25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85899#discussion_r414517265
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/screeninfo/default.nix b/pkgs/development/python-modules/screeninfo/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    inherit pname version;
> +    sha256 = "0vcw54crdgmbzwlrfg80kd1a8p9i10yks8k0szzi0k5q80zhp8xz";
> +  };
> +
> +  # dataclasses is a compatibility shim for python 3.6 ONLY
> +  patchPhase = if isPy36 then "" else ''
> +    substituteInPlace setup.py \
> +      --replace "\"dataclasses\"," ""

How does upstream handle this, if one runs this with Python 3.7? Does is just fail to install?

Maybe there should be some conditional logic here…
