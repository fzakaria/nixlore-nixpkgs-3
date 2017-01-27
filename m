From: "mikefaille" <mikefaille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ring-gtk: cmake can't find libebook from evolution-data-server-3.20.5
Date: Fri, 27 Jan 2017 01:28:34 +0000
Message-ID: <22188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22188
X-GitHub-Login: mikefaille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently, I'm working to package https://ring.cx for Nixos. To build it, I follow build instruction : https://tuleap.ring.cx/plugins/mediawiki/wiki/ring/index.php/Build_Instructions

As reference for my package, I use mainly Debian, Gentoo and Archlinux package source.

As we can see in build instruction, we must compile/package in 3 steps : 

1. Ring Deamon (dring)
2. lrc (aka lib ring client) 
3. Ring GTK 

I already complete steps 1 and 2 successfully. But, as dependency for Ring GTK, I need libebook from pkgs.gnome3.evolution_data_server. 

On the third step, I got this troubles : 
```
(...)
-- GSettings schemas will be compiled to the build directory during the build.
-- GSettings schemas will be installed relative to the cmake install prefix.
-- GSettings shemas will be compiled after install.
-- Found PkgConfig: /nix/store/s0f9f8dblj0s2pnq4gk2ljh0p942zigm-pkg-config-0.29/bin/pkg-config (found version "0.29") 
-- Checking for module 'gtk+-3.0>=3.10'
--   Found gtk+-3.0, version 3.20.9
-- Checking for module 'glib-2.0>=2.40'
--   Found glib-2.0, version 2.48.2
-- Checking for module 'clutter-1.0'
--   Found clutter-1.0, version 1.26.0
-- Checking for module 'clutter-gtk-1.0'
--   Found clutter-gtk-1.0, version 1.8.0
-- Checking for module 'libebook-1.2>=3.10'
--   
CMake Error at /nix/store/6h2cgcb51lcp9zqxk6786fj6lzhxjx50-cmake-3.6.0/share/cmake-3.6/Modules/FindPkgConfig.cmake:424 (message):
  A required package was not found
Call Stack (most recent call first):
  /nix/store/6h2cgcb51lcp9zqxk6786fj6lzhxjx50-cmake-3.6.0/share/cmake-3.6/Modules/FindPkgConfig.cmake:597 (_pkg_check_modules_internal)
  CMakeLists.txt:93 (PKG_CHECK_MODULES)
```

I find where is libebook.pc (for PkgConfig ) here : 
``` 
ls /nix/store/2kqyggkxmnxlm1qi3pg4xzl7kn307ajf-evolution-data-server-3.20.5/lib/pkgconfig/
camel-1.2.pc                  libebackend-1.2.pc  libebook-contacts-1.2.pc  libedata-book-1.2.pc  libedataserver-1.2.pc
evolution-data-server-1.2.pc  libebook-1.2.pc     libecal-1.2.pc            libedata-cal-1.2.pc   libedataserverui-1.2.pc
```

And, I can see my includes for libebook here : 
```
ls /nix/store/2kqyggkxmnxlm1qi3pg4xzl7kn307ajf-evolution-data-server-3.20.5/include/evolution-data-server/libebook 
camel-1.2.pc                  libebackend-1.2.pc  libebook-contacts-1.2.pc  libedata-book-1.2.pc  libedataserver-1.2.pc
evolution-data-server-1.2.pc  libebook-1.2.pc     libecal-1.2.pc            libedata-cal-1.2.pc   libedataserverui-1.2.pc
```

### Steps to reproduce

1. package dring
2. package lrc
3. use the following configuration : 
https://gist.github.com/mikefaille/5ee111eae8433b7b253d6f90b95c67dd

## Technical details

* System: 16.09.git.df98752 (Flounder)
* Nix version: nix-env (Nix) 1.11.6
* Nixpkgs version: "16.09.git.df98752M"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22188
