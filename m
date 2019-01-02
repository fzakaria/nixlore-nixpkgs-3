From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: add protobuf for chromecast support!
Date: Wed, 02 Jan 2019 20:34:38 +0000
Message-ID: <53184.rc244846577@nixpkgs.nixlore.dev>
In-Reply-To: <53184.rc244692732@nixpkgs.nixlore.dev>
References: <53184@nixpkgs.nixlore.dev> <53184.rc244692732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53184#discussion_r244846577
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vlc/default.nix b/pkgs/applications/video/vlc/default.nix
> @@ -39,7 +40,7 @@ stdenv.mkDerivation rec {
>      libkate libtiger libv4l samba liboggz libass libdvbpsi libva
>      xorg.xlibsWrapper xorg.libXv xorg.libXvMC xorg.libXpm xorg.xcbutilkeysyms
>      libdc1394 libraw1394 libopus libebml libmatroska libvdpau libsamplerate
> -    fluidsynth wayland wayland-protocols
> +    fluidsynth wayland wayland-protocols protobuf

Good idea, unsure.  It does retain a dep via libtool files it looks like?

```
$ PAGER= nix why-depends -f . vlc protobuf --all                                                       14:33:09 on 19-01-02
/nix/store/a7y3ssv1dmv4dhv2qjxczybjr3ia1ds0-vlc-3.0.5
╚═══lib/vlc/plugins/stream_out/libstream_out_chromecast_plugin.la: … -lpthread -lsystemd /nix/store/bscqmp3iisv2liwa7gdrnvs9paixak6a-protobuf-3.6.1/lib/libprotobuf-…
    lib/vlc/plugins/stream_out/libstream_out_chromecast_plugin.so: …dbus-1.12.12-lib/lib:/nix/store/bscqmp3iisv2liwa7gdrnvs9paixak6a-protobuf-3.6.1/lib:/nix/store/b…
    => /nix/store/bscqmp3iisv2liwa7gdrnvs9paixak6a-protobuf-3.6.1
```
