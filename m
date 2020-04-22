From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add openttd `nml` and `grfcodec` tools
Date: Wed, 22 Apr 2020 13:05:43 +0000
Message-ID: <85698.rc412964251@nixpkgs.nixlore.dev>
In-Reply-To: <85698.patch.277d1a156909@nixpkgs.nixlore.dev>
References: <85698@nixpkgs.nixlore.dev> <85698.patch.277d1a156909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85698#discussion_r412964251
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openttd/grfcodec.nix b/pkgs/games/openttd/grfcodec.nix
> @@ -0,0 +1,31 @@
> [...]
> +    sha256 = "15dl3v9n02j0zrlxazkv90zsp9z14swqz4c0q36b5hsfcdxjdhnl";
> +  };
> +
> +  # prePatch = ''
> +  #   sed -E -i 's,Image.VERSION,Image.PILLOW_VERSION,g' nml/version_info.py
> +  # '';
> +
> +  buildInputs = with pkgs; [boost];

`buildInputs = [ boost ]; ` should suffice (replace `pkgs` with `boost` on line 1)
