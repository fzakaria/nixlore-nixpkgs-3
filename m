From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Updates gstreamer and plugins to 1.14.0
Date: Sun, 01 Apr 2018 11:52:00 +0000
Message-ID: <38149.rc178456005@nixpkgs.nixlore.dev>
In-Reply-To: <38149.rc178446907@nixpkgs.nixlore.dev>
References: <38149@nixpkgs.nixlore.dev> <38149.rc178446907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38149#discussion_r178456005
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

This is the bug that removed the pc file: https://bugzilla.gnome.org/show_bug.cgi?id=780657 The removal does not make sense to me even with this added context – unless they only want to build tests in `gst-build`, whatever that is.
