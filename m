From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crumbs: init at version 0.0.3
Date: Thu, 04 Apr 2019 15:20:19 +0000
Message-ID: <58960.rc272233071@nixpkgs.nixlore.dev>
In-Reply-To: <58960.patch.be04b0d977fd@nixpkgs.nixlore.dev>
References: <58960@nixpkgs.nixlore.dev> <58960.patch.be04b0d977fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58960#discussion_r272233071
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/crumbs/default.nix b/pkgs/applications/misc/crumbs/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  configurePhase = ''
> +    automake --add-missing
> +    ./configure --disable-dependency-tracking --prefix=$out
> +  '';
> +
> +  buildInputs =
> +    [ automake
> +      autoconf

automake and autoconf are executed when building, not at runtime, so they should go in `nativeBuildInputs` instead of `buildInputs`.
In any case, if you replace them by `autoreconfHook`, you can get rid of the custom `configurePhase`.
