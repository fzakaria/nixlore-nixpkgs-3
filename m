From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] package GNOME Builder
Date: Mon, 30 Jul 2018 19:37:34 +0000
Message-ID: <44217.rc206295330@nixpkgs.nixlore.dev>
In-Reply-To: <44217.patch.f2434d120855@nixpkgs.nixlore.dev>
References: <44217@nixpkgs.nixlore.dev> <44217.patch.f2434d120855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44217#discussion_r206295330
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/gnome-builder/default.nix b/pkgs/applications/editors/gnome-builder/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = gnome3.updateScript { packageName = pname; };
> +
> +  meta = with stdenv.lib; {
> +    description = "An IDE for writing GNOME-based software";
> +    homepage = https://wiki.gnome.org/Apps/Builder;
> +    license = licenses.gpl3;

It is `gpl3Plus`: https://gitlab.gnome.org/GNOME/gnome-builder/blob/fdb29cc83a520fbc55047bf8e643b5d14d3df64c/meson.build#L2
