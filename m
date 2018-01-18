From: "vidbina" <vidbina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireshark 2.4.4 build broken
Date: Thu, 18 Jan 2018 13:50:02 +0000
Message-ID: <34003.c358651581@nixpkgs.nixlore.dev>
In-Reply-To: <34003@nixpkgs.nixlore.dev>
References: <34003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34003#issuecomment-358651581
X-GitHub-Login: vidbina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was just reading through CMakeLists.txt and the general outline 

```CMake
if( CMAKE_C_COMPILER_ID MATCHES "MSVC") # checking if we're using the C compiler for Win
  # ... who cares
else()
  # ...
  find_package(Qt5Core) # line 444
  # ...
endif()

# ...

if(BUILD_wireshark_gtk) # line 770
# ...
```
seems to suggest that Qt5Core is required even with `BUILD_wireshark_gtk` set :confused:. Does anyone know why? An [old (from 2013) post](https://blog.wireshark.org/2013/10/switching-to-qt/) seems to suggest that the Wireshark team considered moving away from GTK towards Qt for cross-platform development convenience's sake, but I'm not sure if that means that the latest wireshark releases have a Qt dependency regardless of the chosen front-end.

I also tried building `wireshark-cli` and get the exact same error until I resort to always loading the qt5 inputs. 

```diff
diff --git a/pkgs/applications/networking/sniffers/wireshark/default.nix b/pkgs/applications/networking/sniffers/wireshark/default.nix
index 5c7aaa7f054..9845c13c6d9 100644
--- a/pkgs/applications/networking/sniffers/wireshark/default.nix
+++ b/pkgs/applications/networking/sniffers/wireshark/default.nix
@@ -32,7 +32,7 @@ in stdenv.mkDerivation {
   buildInputs = [
     gettext pcre perl pkgconfig libpcap lua5 libssh openssl libgcrypt
     libgpgerror gnutls geoip c-ares python glib zlib
-  ] ++ optionals withQt  (with qt5; [ qtbase qtmultimedia qtsvg qttools ])
+  ] ++ (with qt5; [ qtbase qtmultimedia qtsvg qttools ])
     ++ optionals withGtk [ gtk3 librsvg gsettings_desktop_schemas ]
     ++ optionals stdenv.isLinux  [ libcap libnl ]
     ++ optionals stdenv.isDarwin [ SystemConfiguration ApplicationServices gmp ];

```

> **DISCLAIMER**: I'm just messing around though. Perhaps there is a way to build the GTK variant without the Qt deps present.

@aKriJcz, I just use the Qt variant of Wireshark and that works fine. Is there a reason why you are not using it? There is a chance that the conclusion will be drawn to remove the GTK variant for Wireshark and just support Qt going forward.
