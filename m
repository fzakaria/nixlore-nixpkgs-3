From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] drip: init at 0.2.4
Date: Tue, 28 Nov 2017 13:38:08 +0000
Message-ID: <32120.rc153492946@nixpkgs.nixlore.dev>
In-Reply-To: <32120.patch.6f52bf806328@nixpkgs.nixlore.dev>
References: <32120@nixpkgs.nixlore.dev> <32120.patch.6f52bf806328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32120#discussion_r153492946
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/drip/default.nix b/pkgs/development/tools/drip/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir $out
> +    cp ./* $out -r
> +    wrapProgram $out/bin/drip \
> +      --prefix PATH : "${which}/bin"

I wonder if `jre` should also be there or if this should be up to the user to decide.
