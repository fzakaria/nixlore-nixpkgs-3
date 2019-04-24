From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add mutter nvidiga eglstream support
Date: Wed, 24 Apr 2019 03:55:31 +0000
Message-ID: <60100.rc277947339@nixpkgs.nixlore.dev>
In-Reply-To: <60100.patch.bccb6aeac53d@nixpkgs.nixlore.dev>
References: <60100@nixpkgs.nixlore.dev> <60100.patch.bccb6aeac53d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60100#discussion_r277947339
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/egl-wayland/default.nix b/pkgs/development/libraries/egl-wayland/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +      substituteInPlace eglexternalplatform.pc \
> +        --replace "/usr/include/EGL" "$out/include"
> +      mkdir -p "$out/share/pkgconfig"
> +      cp eglexternalplatform.pc "$out/share/pkgconfig/"
> +    '';
> +
> +    meta = {
> +      license     = lib.licenses.mit;

Can we not align these like this? It can create merge conflicts, make the diffs hard to read, and isn't a style widely using in nixpkgs.
