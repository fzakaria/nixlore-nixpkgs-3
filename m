From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] umockdev: init at 0.8.13
Date: Sat, 18 Mar 2017 19:02:47 +0000
Message-ID: <23967.rc106788530@nixpkgs.nixlore.dev>
In-Reply-To: <23967.patch.06db15a6cd6a@nixpkgs.nixlore.dev>
References: <23967@nixpkgs.nixlore.dev> <23967.patch.06db15a6cd6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23967#discussion_r106788530
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/umockdev/default.nix b/pkgs/development/libraries/umockdev/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  prePatch = ''
> +    sed -i 's|include $(top_srcdir)/docs/gtk-doc.make||g' docs/reference/Makefile.am
> +   sed -i 's|+=|=|g' docs/reference/Makefile.am
> +   '';
> +
> +  preConfigure = ''
> +    #  sed -i 's|gobject-2.0 >= 2.32.0 gio-2.0 >= 2.32.0 gio-unix-2.0 >= 2.32.0)|gobject-2.0 >= 2.32.0, gio-2.0 >= 2.32.0, gio-unix-2.0 >= 2.32.0)|g' configure
> +    '';

This can be removed because the only line is commented out, right?
