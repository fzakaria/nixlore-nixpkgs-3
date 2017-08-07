From: "evrim" <evrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Android Open Source Project
Date: Mon, 07 Aug 2017 02:07:29 +0000
Message-ID: <21222.c320551441@nixpkgs.nixlore.dev>
In-Reply-To: <21222@nixpkgs.nixlore.dev>
References: <21222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21222#issuecomment-320551441
X-GitHub-Login: evrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ping @spacekitteh @abbradar
<pre>
{ pkgs ? import <nixpkgs> {} }:

let
  jdk =  pkgs.callPackage &lt;nixpkgs/pkgs/development/compilers/openjdk/8.nix&gt; {
    bootjdk = pkgs.callPackage &lt;nixpkgs/pkgs/development/compilers/openjdk/bootstrap.nix&gt; { version = "8"; };
    inherit (pkgs.gnome2) GConf gnome_vfs;
    minimal = true;
  };
  fhs = pkgs.buildFHSUserEnv {
    name = "android-env";
    targetPkgs = pkgs: with pkgs;
      [ git
        gitRepo
        gnupg1compat
        python2
        curl
        procps
	openssl
	gnumake
	nettools
	rsync
	androidenv.buildTools
	androidenv.platformTools
	ccache
	ncurses5
	jdk
	schedtool
	utillinux
	m4
        gperf
	perl
	libxml2
	zip
	unzip
	bison
	flex
	lzop
	bc
        which
	gcc
	binutils
	coreutils
	gdb
      ];
    multiPkgs = pkgs: with pkgs;
      [ zlib
      ];
    extraOutputsToInstall = [ "dev" ];
    runScript = "bash";
    profile = ''
      export USE_CCACHE=1
      export ANDROID_JAVA_HOME=${jdk.home}
      export LANG=C
      unset _JAVA_OPTIONS
      export BUILD_NUMBER=$(date --utc +%Y.%m.%d.%H.%M.%S)
      export DISPLAY_BUILD_NUMBER=true
    '';
  };
in fhs.env
</pre>

<pre>
bash-4.4$ ldd $(which java)
	linux-vdso.so.1 (0x000075585ff92000)
	libpthread.so.0 => /usr/lib/libpthread.so.0 (0x000075585fb53000)
	libz.so.1 => /usr/lib/libz.so.1 (0x000075585f93c000)
	libjli.so => /nix/store/xbr1i9c1gmz4if9l8g75pw6xzj7s1d9n-openjdk-8u141b15-jre/lib/openjdk/jre/lib/amd64/jli/libjli.so (0x000075585f72c000)
	libdl.so.2 => /usr/lib/libdl.so.2 (0x000075585f528000)
	libc.so.6 => /usr/lib/libc.so.6 (0x000075585f189000)
	/nix/store/l48biijfr1j6d5kdg911051x2phfjrz7-glibc-2.25/lib/ld-linux-x86-64.so.2 (0x000075585fd71000)
</pre>
