From: "mikefaille" <mikefaille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ring-gtk: cmake can't find libebook from evolution-data-server-3.20.5
Date: Tue, 15 Mar 2022 06:18:56 +0000
Message-ID: <22188.c1067605724@nixpkgs.nixlore.dev>
In-Reply-To: <22188@nixpkgs.nixlore.dev>
References: <22188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22188#issuecomment-1067605724
X-GitHub-Login: mikefaille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realized my gist was secret !

Sorry. Here is my configuration 


```
{ fetchurl,  fetchpatch, stdenv, cmake, gnutls, lrc, pkgconfig, gnome3, qt57, xorg, libXdmcp, epoxy, at_spi2_core,       evolution_data_server }:
 #  glib, pkgconfig, autoconf, automake, which, libtool, gettext,
# perl, pjsip, libyamlcpp, jsoncpp, alsaLib, libpulseaudio, libsamplerate, libsndfile, dbus,
# dbus_cplusplus, restbed, ffmpeg, libudev, x11, libva-full, pcre, gsm, speex, ilbc, libopus, opendht, cryptopp, boost, libmsgpack, file }:


with stdenv.lib;
stdenv.mkDerivation rec {
  name = "dring-${rev}";
  rev = "20170119.1.7c580b1";


  src = fetchurl {
    url = "https://dl.ring.cx/ring-release/tarballs/ring_${rev}.tar.gz";
    sha256 = "0bdf0i8k8zygmzlfzn5i0r8g94lagr8fv7igpj309g18wf1mygs1";
  };
  # src = concatStrings [srcTmp "/deamon"];
  nativeBuildInputs = [ cmake gnutls.dev lrc pkgconfig gnome3.gtk.dev qt57.qtbase.dev xorg.libpthreadstubs gnome3.clutter_gtk libXdmcp epoxy at_spi2_core gnome3.evolution_data_server ]; # glib pkgconfig autoconf automake which libtool perl pjsip gettext libyamlcpp jsoncpp alsaLib libpulseaudio libsamplerate libsndfile dbus dbus_cplusplus restbed ffmpeg libudev x11 libva-full pcre gsm speex ilbc libopus.dev opendht cryptopp boost libmsgpack ];
  
  setSourceRoot = "cd ring-project/client-gnome; export sourceRoot=`pwd`";
  cmakeFlags =  [


      "-DCMAKE_INCLUDE_PATH=${gnome3.evolution_data_server}/include/evolution-data-server/libebook"
  ];


  preConfigure = ''
      export PKG_CONFIG_PATH=$PKG_CONFIG_PATH:${gnome3.evolution_data_server}/usr/lib/pkgconfig
  '';

  meta = {
    description = "";

    longDescription = ''

    '';

    homepage = "";
    # license = ;

    maintainers = with maintainers; [ mikefaille ];
    platforms = platforms.gnu;  # arbitrary choice
  };
}
```
