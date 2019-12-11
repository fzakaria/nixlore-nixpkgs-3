From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pop-gtk-theme: init at 2019-11-13
Date: Wed, 11 Dec 2019 13:33:06 +0000
Message-ID: <75494.rc356599462@nixpkgs.nixlore.dev>
In-Reply-To: <75494.patch.79850f5df836@nixpkgs.nixlore.dev>
References: <75494@nixpkgs.nixlore.dev> <75494.patch.79850f5df836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75494#discussion_r356599462
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/pop-gtk/default.nix b/pkgs/data/themes/pop-gtk/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +    patchShebangs .
> +
> +    substituteInPlace Makefile \
> +      --replace '/bin/bash' '${bash}/bin/bash'
> +
> +    substituteInPlace Makefile \
> +      --replace '/usr/share/themes' '${placeholder "out"}/share/themes'

Personally I've used

```
  installFlags = [
    "DESTDIR=${placeholder "out"}"
    "BASE_DIR=/share/themes"
  ];
```
Re-checking now I see there is an additional hardcoded `/usr/share/themes` path in the `install-gnome-shell` target but it doesn't get invoked by default.
