From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia Pkgs in NixOS
Date: Tue, 14 May 2019 08:03:57 +0000
Message-ID: <20649.c492123976@nixpkgs.nixlore.dev>
In-Reply-To: <20649@nixpkgs.nixlore.dev>
References: <20649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20649#issuecomment-492123976
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tbenst No dice. `LD_LIBRARY_PATH` already contains `/lib` in the chroot, which has symlinks for all libraries, so all libraries should be visible. The problem on my machine (NixOS unstable) is that Julia calls `ldconfig -p`, which fails due to `ld.so.cache` not being available. I now have the following big hack to create `ld.so.cache` in the chroot, and building Julia packages works:

~~~nix
self: super: {

julia-fhs =
let
  ldconfigWrapper = with super; stdenv.mkDerivation {
    name = "ldconfig-env";

    nativeBuildInputs = [ makeWrapper ];

    phases = [ "installPhase" "fixupPhase" ];

    installPhase = ''
      makeWrapper ${glibc.bin}/bin/ldconfig $out/sbin/ldconfig \
        --add-flags "-C /usr/ld.so.cache"
    '';
  };
in
  super.buildFHSUserEnv {
    name = "julia-fhs";
  
    targetPkgs = pkgs: with pkgs; [
      ldconfigWrapper
  
      julia_11
  
      autoconf
      binutils
      coreutils
      gnumake
      m4
      pkgconfig
      stdenv.cc
      utillinux
  
      curl
      git
  
      cairo
      fontconfig
      freetype
      gettext
      glib
      libintl
      libpng
      libffi
      librsvg
      pango
      pixman
      zlib
    ];
  
    extraBuildCommands = with super; ''
      # Cannot write to /etc?
      echo "$out/lib" > $out/usr/ld.so.conf
      ldconfig -f $out/usr/ld.so.conf -C $out/usr/ld.so.cache
    '';

    runScript = "julia";
  };
}
~~~
