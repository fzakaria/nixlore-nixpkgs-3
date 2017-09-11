From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yabar: minor derivation improvements
Date: Mon, 11 Sep 2017 21:17:48 +0000
Message-ID: <29184.rc138194512@nixpkgs.nixlore.dev>
In-Reply-To: <29184.patch.178251001a65@nixpkgs.nixlore.dev>
References: <29184@nixpkgs.nixlore.dev> <29184.patch.178251001a65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29184#discussion_r138194512
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/yabar/build.nix b/pkgs/applications/window-managers/yabar/build.nix
> @@ -0,0 +1,49 @@
> [...]
> +    cairo gdk_pixbuf libconfig pango pkgconfig xcbutilwm
> +    alsaLib wirelesstools asciidoc libxslt makeWrapper
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace ./Makefile \
> +      --replace "\$(shell git describe)" "${version}" \
> +      --replace "a2x" "${asciidoc}/bin/a2x --no-xmllint"

Just as an aside, since `asciidoc` is in `buildInputs` its bin directory will be in PATH. So it would be sufficient to have
```
--replace "a2x" "a2x --no-xmllint"
```
here. No need to change unless you feel like it. Just thought I'd highlight it.
