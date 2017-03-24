From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualbox VMs unable to open Pulseaudio device
Date: Fri, 24 Mar 2017 02:41:57 +0000
Message-ID: <24259.c288917931@nixpkgs.nixlore.dev>
In-Reply-To: <24259@nixpkgs.nixlore.dev>
References: <24259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24259#issuecomment-288917931
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the proper place is this (didn't realise this before, due to broken syntax highlighting.. : -/):
```
modified   pkgs/applications/virtualization/virtualbox/default.nix
@@ -80,6 +80,7 @@ in stdenv.mkDerivation {
       ''}
     ' src/VBox/Main/xml/Settings.cpp \
       src/VBox/Devices/Audio/{alsa,pulse}_stubs.c \
+      src/VBox/Devices/Audio_50/pulse_stubs.c \
       include/VBox/dbus-calls.h
     export USER=nix
     set +x
```
..because:
```
deepfire@andromedae:~/tmp/VirtualBox-5.1.14$ ag libpulse.so
src/VBox/Main/xml/Settings.cpp
6785:            RTLdrIsLoadable("libpulse.so.0"))

src/VBox/Devices/Audio_50/pulse_stubs.c
27:#define VBOX_PULSE_LIB "libpulse.so.0"

src/VBox/Devices/Audio/pulse_stubs.c
27:#define VBOX_PULSE_LIB "libpulse.so.0"
```
..and `src/VBox/Devices/Audio_50/pulse_stubs.c` wasn't covered.
