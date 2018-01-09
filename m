From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] mate-desktop: some fixes, improvements, and new packages
Date: Tue, 09 Jan 2018 00:39:39 +0000
Message-ID: <33039.rc160294393@nixpkgs.nixlore.dev>
In-Reply-To: <33039.rc160269597@nixpkgs.nixlore.dev>
References: <33039@nixpkgs.nixlore.dev> <33039.rc160269597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33039#discussion_r160294393
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/mate/python-caja/default.nix b/pkgs/desktops/mate/python-caja/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  buildInputs = [
> +    gtk3
> +    caja
> +    pythonPackages.python
> +    pythonPackages.pygobject3
> +  ];
> +
> +  configureFlags = [ "--with-cajadir=$$out/lib/caja/extensions-2.0" ];

Ok, fair enough. But it really is a bad pattern to do, it's a completely unpredictable whether it's going to work or not, or even fail silently.

For example before commit 3d59a8e1a8341d09689d4ace8765ae134c264fe7 ncurses appeared to build fine, but the pkgconfig file was wrong, containing unexpanded `$(out)` / `$$out` etc.
