From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add mutter nvidiga eglstream support
Date: Wed, 24 Apr 2019 14:09:30 +0000
Message-ID: <60100.rc278144825@nixpkgs.nixlore.dev>
In-Reply-To: <60100.rc277947339@nixpkgs.nixlore.dev>
References: <60100@nixpkgs.nixlore.dev> <60100.rc277947339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60100#discussion_r278144825
X-GitHub-Login: hedning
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

Yep, some copy paste sneaking in there.
