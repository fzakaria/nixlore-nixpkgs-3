From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipster: init at unstable 2016-09-12
Date: Wed, 09 Nov 2016 21:12:25 +0000
Message-ID: <20290.rc87277966@nixpkgs.nixlore.dev>
In-Reply-To: <20290.rc87275162@nixpkgs.nixlore.dev>
References: <20290@nixpkgs.nixlore.dev> <20290.rc87275162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20290#discussion_r87277966
X-GitHub-Login: magnetophon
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

of course, why do you ask?
