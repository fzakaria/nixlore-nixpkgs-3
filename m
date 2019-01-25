From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Fri, 25 Jan 2019 15:44:33 +0000
Message-ID: <44086.rc251030584@nixpkgs.nixlore.dev>
In-Reply-To: <44086.patch.071f3b34e62a@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev> <44086.patch.071f3b34e62a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r251030584
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/filemagic/default.nix b/pkgs/development/python-modules/filemagic/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace magic/api.py --replace "ctypes.util.find_library('magic')" \
> +      "'${file}/lib/libmagic${stdenv.hostPlatform.extensions.sharedLibrary}'"
> +  '';
> +
> +  checkInputs = [ mock ];

We need to constrain `unittest2` here like https://github.com/aliles/filemagic/blob/138649062f769fb10c256e454a3e94ecfbf3017b/setup.py#L54
