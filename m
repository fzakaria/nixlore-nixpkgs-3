From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sweethome3d impure? copied package don't work
Date: Mon, 12 Aug 2019 20:40:37 +0000
Message-ID: <66471.c520586470@nixpkgs.nixlore.dev>
In-Reply-To: <66471@nixpkgs.nixlore.dev>
References: <66471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66471#issuecomment-520586470
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the program copies some so files to `/tmp` on start-up:

```ShellSession
$ ldd /tmp/extension*.so
/tmp/extension444705103117971428.so:
ldd: warning: you do not have execution permission for `/tmp/extension444705103117971428.so'
    linux-vdso.so.1 (0x00007ffdddf84000)
    libX11.so.6 => not found
    libXxf86vm.so.1 => /nix/store/kc9xzzyrakzdrqvli0vz7d59spj4r3dr-libXxf86vm-1.1.4/lib/libXxf86vm.so.1 (0x00007fdbbb4b7000)
    libXrender.so.1 => not found
    libjawt.so => not found
    libc.so.6 => /nix/store/iykxb0bmfjmi7s53kfg6pjbfpd8jmza6-glibc-2.27/lib/libc.so.6 (0x00007fdbbb301000)
    libX11.so.6 => /nix/store/fz6s5xxd1c6wgfm9c3g2dz0hnjj1nqn6-libX11-1.6.7/lib/libX11.so.6 (0x00007fdbbb1bd000)
    libXext.so.6 => /nix/store/ld1awxg8k5aaxndi5i8qcj8ml0yjdb8g-libXext-1.3.4/lib/libXext.so.6 (0x00007fdbbb1a8000)
    /nix/store/iykxb0bmfjmi7s53kfg6pjbfpd8jmza6-glibc-2.27/lib64/ld-linux-x86-64.so.2 (0x00007fdbbb6c4000)
    libxcb.so.1 => /nix/store/vsh5fm04m6wk1pxdgk9p66sqgnpi7wya-libxcb-1.13.1/lib/libxcb.so.1 (0x00007fdbbb17d000)
    libdl.so.2 => /nix/store/iykxb0bmfjmi7s53kfg6pjbfpd8jmza6-glibc-2.27/lib/libdl.so.2 (0x00007fdbbb178000)
    libXau.so.6 => /nix/store/4mj4wmhy664yjxwp57766vcr770jn798-libXau-1.0.9/lib/libXau.so.6 (0x00007fdbbb173000)
    libXdmcp.so.6 => /nix/store/khw0pddjxljm04k3ssfbx7ii3pyq4vh1-libXdmcp-1.1.3/lib/libXdmcp.so.6 (0x00007fdbbb169000)
/tmp/extension4135255653085348156.so:
ldd: warning: you do not have execution permission for `/tmp/extension4135255653085348156.so'
    linux-vdso.so.1 (0x00007fffd81ea000)
    libc.so.6 => /nix/store/iykxb0bmfjmi7s53kfg6pjbfpd8jmza6-glibc-2.27/lib/libc.so.6 (0x00007f780d334000)
    /nix/store/iykxb0bmfjmi7s53kfg6pjbfpd8jmza6-glibc-2.27/lib64/ld-linux-x86-64.so.2 (0x00007f780d6ee000)
/tmp/extension6265797356284319317.so:
ldd: warning: you do not have execution permission for `/tmp/extension6265797356284319317.so'
    linux-vdso.so.1 (0x00007ffed01ac000)
    libX11.so.6 => not found
    libc.so.6 => /nix/store/iykxb0bmfjmi7s53kfg6pjbfpd8jmza6-glibc-2.27/lib/libc.so.6 (0x00007f816b64d000)
    /nix/store/iykxb0bmfjmi7s53kfg6pjbfpd8jmza6-glibc-2.27/lib64/ld-linux-x86-64.so.2 (0x00007f816babe000)
/tmp/extension6993359893675513939.so:
ldd: warning: you do not have execution permission for `/tmp/extension6993359893675513939.so'
    linux-vdso.so.1 (0x00007ffcf6179000)
    libX11.so.6 => not found
    libXxf86vm.so.1 => /nix/store/kc9xzzyrakzdrqvli0vz7d59spj4r3dr-libXxf86vm-1.1.4/lib/libXxf86vm.so.1 (0x00007f6d2d447000)
    libXrender.so.1 => not found
    libc.so.6 => /nix/store/iykxb0bmfjmi7s53kfg6pjbfpd8jmza6-glibc-2.27/lib/libc.so.6 (0x00007f6d2d291000)
    libX11.so.6 => /nix/store/fz6s5xxd1c6wgfm9c3g2dz0hnjj1nqn6-libX11-1.6.7/lib/libX11.so.6 (0x00007f6d2d14f000)
    libXext.so.6 => /nix/store/ld1awxg8k5aaxndi5i8qcj8ml0yjdb8g-libXext-1.3.4/lib/libXext.so.6 (0x00007f6d2d138000)
    /nix/store/iykxb0bmfjmi7s53kfg6pjbfpd8jmza6-glibc-2.27/lib64/ld-linux-x86-64.so.2 (0x00007f6d2d65a000)
    libxcb.so.1 => /nix/store/vsh5fm04m6wk1pxdgk9p66sqgnpi7wya-libxcb-1.13.1/lib/libxcb.so.1 (0x00007f6d2d10d000)
    libdl.so.2 => /nix/store/iykxb0bmfjmi7s53kfg6pjbfpd8jmza6-glibc-2.27/lib/libdl.so.2 (0x00007f6d2d108000)
    libXau.so.6 => /nix/store/4mj4wmhy664yjxwp57766vcr770jn798-libXau-1.0.9/lib/libXau.so.6 (0x00007f6d2d103000)
    libXdmcp.so.6 => /nix/store/khw0pddjxljm04k3ssfbx7ii3pyq4vh1-libXdmcp-1.1.3/lib/libXdmcp.so.6 (0x00007f6d2d0fb000)
$ for f in /tmp/extension*.so
      echo "$f:"
      patchelf --print-rpath $f
  end
/tmp/extension444705103117971428.so:
/nix/store/kc9xzzyrakzdrqvli0vz7d59spj4r3dr-libXxf86vm-1.1.4/lib
/tmp/extension4135255653085348156.so:

/tmp/extension6265797356284319317.so:

/tmp/extension6993359893675513939.so:
/nix/store/kc9xzzyrakzdrqvli0vz7d59spj4r3dr-libXxf86vm-1.1.4/lib
```

Two of the programs match to libraries in the `sweethome3d.application.src` but I could not match the other two; also I do not have the same filenames as you.

```ShellSession
$ diffoscope '/tmp/extension6265797356284319317.so' '/nix/store/fla0cgm6v5jg3c86ig3sp6bna0yq88w7-SweetHome3D-r6750/lib/java3d-1.6/linux/amd64/libjogl_desktop.so'
$ diffoscope '/tmp/extension4135255653085348156.so' '/nix/store/fla0cgm6v5jg3c86ig3sp6bna0yq88w7-SweetHome3D-r6750/lib/java3d-1.6/linux/amd64/libgluegen-rt.so
```

Not sure what libraries’ RPATH should be patched but perhaps adding the following to wrapper would work as well:

```diff
--- a/pkgs/applications/misc/sweethome3d/default.nix
+++ b/pkgs/applications/misc/sweethome3d/default.nix
@@ -55,6 +55,7 @@ let
 
       makeWrapper ${jre}/bin/java $out/bin/$exec \
         --prefix XDG_DATA_DIRS : "$XDG_ICON_DIRS:${gtk3.out}/share:${gsettings-desktop-schemas}/share:$out/share:$GSETTINGS_SCHEMAS_PATH" \
+        --prefix LD_LIBRARY_PATH : "${libXxf86vm}/lib" \
         --add-flags "-jar $out/share/java/${module}-${version}.jar -cp $out/share/java/Furniture.jar:$out/share/java/Textures.jar:$out/share/java/Help.jar -d${toString stdenv.hostPlatform.parsed.cpu.bits}"
     '';
 
```
