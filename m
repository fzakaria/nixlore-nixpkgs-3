From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: init at 1.10.45
Date: Sun, 08 Jul 2018 04:44:50 +0000
Message-ID: <43142.rc200829116@nixpkgs.nixlore.dev>
In-Reply-To: <43142.patch.0eef67d9fdf9@nixpkgs.nixlore.dev>
References: <43142@nixpkgs.nixlore.dev> <43142.patch.0eef67d9fdf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43142#discussion_r200829116
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/super-productivity/default.nix b/pkgs/applications/networking/super-productivity/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +    dpkg
> +    gtk3  # needed for GSETTINGS_SCHEMAS_PATH
> +  ];
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  unpackPhase = "true";
> +  buildCommand = ''

It's a bit awkward to have all phases in one like this, makes overriding difficult.
