From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipster: init at unstable 2016-09-12
Date: Wed, 09 Nov 2016 20:54:34 +0000
Message-ID: <20290.rc87275162@nixpkgs.nixlore.dev>
In-Reply-To: <20290.patch.2c754df9b3cd@nixpkgs.nixlore.dev>
References: <20290@nixpkgs.nixlore.dev> <20290.patch.2c754df9b3cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20290#discussion_r87275162
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/clipster/default.nix b/pkgs/tools/misc/clipster/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  buildInputs =  [ pythonEnv gtk3 libwnck3 makeWrapper ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin/
> +    cp clipster $out/bin/
> +    wrapProgram "$out/bin/clipster" \
> +      --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH"

and its working now?
