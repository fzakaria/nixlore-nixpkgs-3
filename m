From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam In-home-streaming has broken hardware decoding
Date: Sun, 12 May 2019 21:23:32 +0000
Message-ID: <52496.c491630433@nixpkgs.nixlore.dev>
In-Reply-To: <52496@nixpkgs.nixlore.dev>
References: <52496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52496#issuecomment-491630433
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@uvNikita: A bit more than that is required unfortunately. You have to launch steam and before you start streaming manually overwrite files in the steam-runtime directory (ubuntu12_32) with updated so files. Then launch steam streaming from the UI and this should work. Here is list of files that you need to replace with update versions:
```
+    ln -s /lib32/steam-runtime/lib/libavcodec*.so* /foo
+    ln -s /lib32/steam-runtime/lib/libavutil*.so* /foo
+    ln -s /lib32/steam-runtime/lib/libavresample*.so* /foo
+    ln -s /lib32/steam-runtime/lib/libavformat*.so* /foo
+    ln -s /lib32/steam-runtime/lib/libgpm*.so* /foo
+    ln -s /lib32/steam-runtime/lib/libswscale*.so* /foo
+    ln -s /lib32/steam-runtime/lib/libgmp*.so* /foo
+    ln -s /lib32/steam-runtime/lib/libp11-kit*.so* /foo
+    ln -s /lib32/steam-runtime/lib/libvideo*.so* /foo
```
The fix will only be temporary and might screw up launching other games during that steam session. steam will also detect the changes on next launch and revert the modifications.

I do think the best strategy is to build a libva1 compatible compile of mesa.

Alternatively switch to parsec. I found it to work much better than steam streaming (no RX480 AMD encoding artefacts anymore, wohoo) and is available from my overlay here:
https://github.com/clefru/nur-packages/tree/master/pkgs/parsecgaming
