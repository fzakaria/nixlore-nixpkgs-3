From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] remarkable-mouse: init at 5.2.1
Date: Fri, 24 Apr 2020 19:38:05 +0000
Message-ID: <85899.rc414817125@nixpkgs.nixlore.dev>
In-Reply-To: <85899.rc414517265@nixpkgs.nixlore.dev>
References: <85899@nixpkgs.nixlore.dev> <85899.rc414517265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85899#discussion_r414817125
X-GitHub-Login: NickHu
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

It's already conditional on `isPy36` - it's not necessary for Python 3.7 (and newer) because `dataclasses` was merged into core. If you look at the `dataclasses` python module, you'll see that it only builds if `isPy36` is true.
