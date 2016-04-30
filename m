From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix qbittorent qmake build error
Date: Sat, 30 Apr 2016 19:31:39 +0000
Message-ID: <15056.c215989034@nixpkgs.nixlore.dev>
In-Reply-To: <15056@nixpkgs.nixlore.dev>
References: <15056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15056#issuecomment-215989034
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I came to a fix after some research. In particular #14938 has some hints.

Basically with `qmakeHook` the normal configuration phase is not run, but one specially tailored to `qmake`. But `qbittorrent` should be build with the normal `configure`. Therefore `qmakeConfigure` has to be disabled.

With the additional patch below it works for me.

``` patch
diff --git a/pkgs/applications/networking/p2p/qbittorrent/default.nix b/pkgs/applications/networking/p2p/qbittorrent/default.nix
index fd726a5..9ea4131 100644
--- a/pkgs/applications/networking/p2p/qbittorrent/default.nix
+++ b/pkgs/applications/networking/p2p/qbittorrent/default.nix
@@ -22,6 +22,12 @@ stdenv.mkDerivation rec {
   buildInputs = [ boost libtorrentRasterbar qt5.qtbase qt5.qttools ]
     ++ optional guiSupport dbus_libs;

+  dontUseQmakeConfigure = true;
+
+  preConfigure = ''
+    export QT_QMAKE="$qtOut/bin"
+  '';
+
   configureFlags = [
     "--with-boost-libdir=${boost.lib}/lib"
     "--with-boost=${boost.dev}"
```
