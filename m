From: "vvs-" <vvs-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CMake can't find gdkconfig.h and glibconfig.h
Date: Mon, 14 Oct 2019 21:37:05 +0000
Message-ID: <71091.c541936440@nixpkgs.nixlore.dev>
In-Reply-To: <71091@nixpkgs.nixlore.dev>
References: <71091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71091#issuecomment-541936440
X-GitHub-Login: vvs-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. But what others should do when confronted by this problem? Every man for himself?

Here is what I've found. Create `default.nix` expression with the following contents:
```
with import <nixpkgs> { };

stdenv.mkDerivation {
        name = "project";
        buildInputs = [ cmake gtk2 glib ];
        cmakeFlags = [
                "-DGTK2_GDKCONFIG_INCLUDE_DIR=${gtk2.out}/lib/gtk-2.0/include"
                "-DGTK2_GLIBCONFIG_INCLUDE_DIR=${glib.out}/lib/glib-2.0/include"
        ];
}
```
Add other required inputs and CMake flags. Put it in the same folder where top CMakeLists.txt resides. Run `nix-shell` and inside its prompt `cmakeConfigurePhase`. After that everything should work as expected.

For GTK3 change `default.nix` to the following contents:
```
with import <nixpkgs> { };

stdenv.mkDerivation {
        name = "project";
        buildInputs = [ cmake pkgconfig gtk3 glib pcre xorg.libpthreadstubs xorg.libXdmcp libuuid libselinux libsepol libxkbcommon epoxy at_spi2_core dbus ];
}
```
