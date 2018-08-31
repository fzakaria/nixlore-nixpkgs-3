From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Fri, 31 Aug 2018 05:37:52 +0000
Message-ID: <44086.rc214248192@nixpkgs.nixlore.dev>
In-Reply-To: <44086.patch.071f3b34e62a@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev> <44086.patch.071f3b34e62a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r214248192
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/filemagic/default.nix b/pkgs/development/python-modules/filemagic/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace magic/api.py --replace "ctypes.util.find_library('magic')" \
> +      "'${file}/lib/libmagic${stdenv.hostPlatform.extensions.sharedLibrary}'"
> +  '';
> +
> +  doCheck = false;

Why are the tests disabled? Please include a comment.
