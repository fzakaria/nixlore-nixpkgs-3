From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aucatctl: init at 0.1
Date: Sat, 14 Mar 2020 20:58:31 +0000
Message-ID: <82556.rc392618743@nixpkgs.nixlore.dev>
In-Reply-To: <82556.patch.756e16a1d26a@nixpkgs.nixlore.dev>
References: <82556@nixpkgs.nixlore.dev> <82556.patch.756e16a1d26a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82556#discussion_r392618743
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/aucatctl/default.nix b/pkgs/applications/audio/aucatctl/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  outputs = [ "out" "man" ];
> +
> +  prePatch = stdenv.lib.optionalString stdenv.isLinux ''
> +    # Required patching to build on Linux.
> +    substituteInPlace Makefile \
> +      --replace '-lsndio' '-lsndio -lbsd' \
> +      --replace '/usr/local' '${placeholder "out"}'

Is this really only required on Linux?
