From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: init at 1.10.45
Date: Sun, 08 Jul 2018 08:16:25 +0000
Message-ID: <43142.rc200832937@nixpkgs.nixlore.dev>
In-Reply-To: <43142.rc200829116@nixpkgs.nixlore.dev>
References: <43142@nixpkgs.nixlore.dev> <43142.rc200829116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43142#discussion_r200832937
X-GitHub-Login: offlinehacker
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

I just copied slack derivation, i can put it in install phase nad disable other phases, do you think that would be better?
