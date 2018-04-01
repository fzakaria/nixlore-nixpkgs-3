From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Updates gstreamer and plugins to 1.14.0
Date: Sun, 01 Apr 2018 11:34:22 +0000
Message-ID: <38149.rc178455633@nixpkgs.nixlore.dev>
In-Reply-To: <38149.rc178446907@nixpkgs.nixlore.dev>
References: <38149@nixpkgs.nixlore.dev> <38149.rc178446907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38149#discussion_r178455633
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/good/fix_pkgconfig_includedir.patch b/pkgs/development/libraries/gstreamer/good/fix_pkgconfig_includedir.patch
> @@ -0,0 +1,21 @@
> [...]
> + 
> +@@ -20,5 +20,6 @@ foreach p : pkg_files
> +   outfile = p + '-1.0-uninstalled.pc'
> +   configure_file(input : infile,
> +     output : outfile,
> +-    configuration : pkgconf)
> ++    configuration : pkgconf,
> ++    install_dir : pkg_install_dir)

Right, I was grepping for the wrong thing. They are optionally required for tests. Though rather than installing the uninstalled pc file, we should revert GStreamer/gst-plugins-good@1b3bdf3
