From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualbox VMs unable to open Pulseaudio device
Date: Fri, 24 Mar 2017 02:17:16 +0000
Message-ID: <24259.c288914702@nixpkgs.nixlore.dev>
In-Reply-To: <24259@nixpkgs.nixlore.dev>
References: <24259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24259#issuecomment-288914702
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to patch directly into the per-guest process spawned by VBox:
```
modified   pkgs/applications/virtualization/virtualbox/default.nix
@@ -73,6 +73,9 @@ in stdenv.mkDerivation {
     ls kBuild/bin/linux.x86/k* tools/linux.x86/bin/* | xargs -n 1 patchelf --set-interpreter ${stdenv.glibc.out}/lib/ld-linux.so.2
     ls kBuild/bin/linux.amd64/k* tools/linux.amd64/bin/* | xargs -n 1 patchelf --set-interpreter ${stdenv.glibc.out}/lib/ld-linux-x86-64.so.2
     sed -i -e '
+      s@"pthread m rt dl"@"pthread m rt dl ${optionalString (pulseSupport) ''pulse''}"@
+    ' Config.kmk
+    sed -i -e '
       s@"libdbus-1\.so\.3"@"${dbus.lib}/lib/libdbus-1.so.3"@g
       s@"libasound\.so\.2"@"${alsaLib.out}/lib/libasound.so.2"@g
       ${optionalString pulseSupport ''
```
