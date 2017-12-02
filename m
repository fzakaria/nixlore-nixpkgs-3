From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Cheese fixes
Date: Sat, 02 Dec 2017 16:34:13 +0000
Message-ID: <32246.rc154500247@nixpkgs.nixlore.dev>
In-Reply-To: <32246.patch.f816fe6fd3ff@nixpkgs.nixlore.dev>
References: <32246@nixpkgs.nixlore.dev> <32246.patch.f816fe6fd3ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32246#discussion_r154500247
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/gnome-desktop/bubblewrap-paths.patch b/pkgs/desktops/gnome-3/core/gnome-desktop/bubblewrap-paths.patch
> @@ -0,0 +1,19 @@
> [...]
> + 
> +   add_args (array,
> +-	    "bwrap",
> +-	    "--ro-bind", "/usr", "/usr",
> +-	    "--ro-bind", "/lib", "/lib",
> +-	    "--ro-bind", "/lib64", "/lib64",
> ++	    "@BUBBLEWRAP_BIN@",
> ++      "--ro-bind", "/nix", "/nix",

Is binding `/nix` enough or should I rather bind `/nix/store`?
