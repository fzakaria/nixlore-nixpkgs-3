From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvmi: fix libxenctrl dynamic loading
Date: Tue, 04 Sep 2018 08:57:54 +0000
Message-ID: <45865.c418293059@nixpkgs.nixlore.dev>
In-Reply-To: <45865@nixpkgs.nixlore.dev>
References: <45865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45865#issuecomment-418293059
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`autoPatchelfHook` doesn't work in all situations (I can't explain exactly when it does). 
You can get xen into the runpath by manually applying `patchelf` with this:

```
diff --git a/pkgs/development/libraries/libvmi/default.nix b/pkgs/development/libraries/libvmi/default.nix
index 672804b7f39..d5a65b34e44 100644
--- a/pkgs/development/libraries/libvmi/default.nix
+++ b/pkgs/development/libraries/libvmi/default.nix
@@ -23,13 +23,17 @@ stdenv.mkDerivation rec {
     sha256 = "0wbi2nasb1gbci6cq23g6kq7i10rwi1y7r44rl03icr5prqjpdyv";
   };

-  patches = optional xenSupport ./libxenctrl.diff;
-
   buildInputs = [ glib libvirt json_c ] ++ (optional xenSupport xen);
   nativeBuildInputs = [ autoreconfHook bison flex pkgconfig ];

   configureFlags = optional (!xenSupport) "--disable-xen";

+  postFixup = ''
+    libvmi="$out/lib/libvmi.so.0.0.12"
+    oldrpath=$(patchelf --print-rpath "$libvmi")
+    patchelf --set-rpath "$oldrpath:${makeLibraryPath [ xen ]}" "$libvmi"
+  '';
+
   meta = with stdenv.lib; {
     homepage = "http://libvmi.com/";
     description = "A C library for virtual machine introspection";

```

With this change the runpath looks ok:
```
$ readelf -d libvmi.so

Dynamic section at offset 0x376c8 contains 35 entries:
  Tag        Type                         Name/Value
...
 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/kcsi934n6paxnhzqh1hjir4glm9qbrc0-glib-2.56.0/lib:/nix/store/ywwqxvba637x0hc5dj9p2k009p09wrzk-pcre-8.41/lib:/nix/store/sc0pnl3nvw7y46hbbm9zkbxbv6zifxlr-json-c-0.13.1/lib:/nix/store/83lrbvbmxrgv7iz49mgd42yvhi473xp6-glibc-2.27/lib:/nix/store/5a42h1jpphnkygvi5r6mmdxyx7wm6394-xen-4.8.3/lib]
```

Please test if this fixes your dlopen issue.
