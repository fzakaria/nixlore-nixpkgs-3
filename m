From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tracker-miners: switch to meson, some tweaks
Date: Thu, 26 Apr 2018 11:53:40 +0000
Message-ID: <39534.rc184361470@nixpkgs.nixlore.dev>
In-Reply-To: <39534.patch.728013ad6844@nixpkgs.nixlore.dev>
References: <39534@nixpkgs.nixlore.dev> <39534.patch.728013ad6844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39534#discussion_r184361470
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/tracker-miners/default.nix b/pkgs/desktops/gnome-3/core/tracker-miners/default.nix
> @@ -1,47 +1,82 @@
> [...]
>  
>    src = fetchurl {
>      url = "mirror://gnome/sources/${pname}/${gnome3.versionBranch version}/${name}.tar.xz";
>      sha256 = "0mp9m2waii583sjgr61m1ni6py6dry11r0rzidgvw1g4cxhn89j6";
>    };
>  
> -  NIX_CFLAGS_COMPILE = "-I${poppler.dev}/include/poppler";
> +  LIBRARY_PATH = stdenv.lib.makeLibraryPath [ giflib ];

I do not like this, how did this work before? Do we need to open an upstream bug?
