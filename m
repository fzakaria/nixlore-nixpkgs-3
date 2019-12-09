From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird: rewrite (68.2.2 -> 68.3.0)
Date: Mon, 09 Dec 2019 16:54:20 +0000
Message-ID: <75328.rc355564185@nixpkgs.nixlore.dev>
In-Reply-To: <75328.patch.8b8458ade5e0@nixpkgs.nixlore.dev>
References: <75328@nixpkgs.nixlore.dev> <75328.patch.8b8458ade5e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75328#discussion_r355564185
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/thunderbird/default.nix b/pkgs/applications/networking/mailreaders/thunderbird/default.nix
> @@ -1,196 +1,213 @@
> [...]
> +, fontconfig, freetype, icu, pango
> +, libGL, libGLU, xorg , libjpeg, libpng
> +, libnotify, libstartup_notification
> +, llvmPackages, rust-cbindgen
> +, common-updater-scripts, coreutils, curl, gnugrep, writeScript, xidel
>  , debugBuild ? false
> +
> +, gtk3Support ? true, gtk2, gtk3, wrapGAppsHook

Once this has been reformatted we should add a comment explaining that these dependencies are because of gtk3, wayland, ….
