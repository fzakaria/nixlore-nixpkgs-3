From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: don't set dontPatchELF
Date: Wed, 06 Mar 2019 12:41:20 +0000
Message-ID: <55566.c470092782@nixpkgs.nixlore.dev>
In-Reply-To: <55566@nixpkgs.nixlore.dev>
References: <55566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55566#issuecomment-470092782
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
automatically fixing dependencies for ELF files
/nix/store/71d65fplq44y9yn2fvkpn2d3hrszracd-auto-patchelf-hook/nix-support/setup-hook: line 213: echo: write error: Broken pipe
/nix/store/71d65fplq44y9yn2fvkpn2d3hrszracd-auto-patchelf-hook/nix-support/setup-hook: line 210: echo: write error: Broken pipe
```
This must be the problem. I have:
```
automatically fixing dependencies for ELF files
warning: working around a Linux kernel bug by creating a hole of 2088960 bytes in ‘/nix/store/c7az0vsj7a36jdcpzp0v9b0fbmr9vw2z-zoom-us-2.7>
searching for dependencies of /nix/store/c7az0vsj7a36jdcpzp0v9b0fbmr9vw2z-zoom-us-2.7.162522.0121/share/zoom-us/ZoomLauncher
  libstdc++.so.6 -> found: /nix/store/zma4brilgnwffh3qm8n9215frfj0n10g-gcc-7.4.0-lib/lib/../lib64/libstdc++.so.6
setting RPATH to: /nix/store/lgpwsa2vy78nipc37bpsl38nha992mr9-libpulseaudio-12.2/lib:/nix/store/zma4brilgnwffh3qm8n9215frfj0n10g-gcc-7.4.0>
searching for dependencies of /nix/store/c7az0vsj7a36jdcpzp0v9b0fbmr9vw2z-zoom-us-2.7.162522.0121/share/zoom-us/zopen
  libQt5Widgets.so.5 -> found: /nix/store/ydkvwzfq5qjgcs9zj1msrkvxhyqwggcg-qtbase-5.9.7/lib/libQt5Widgets.so.5
  libQt5Gui.so.5 -> found: /nix/store/ydkvwzfq5qjgcs9zj1msrkvxhyqwggcg-qtbase-5.9.7/lib/libQt5Gui.so.5
  libQt5Core.so.5 -> found: /nix/store/ydkvwzfq5qjgcs9zj1msrkvxhyqwggcg-qtbase-5.9.7/lib/libQt5Core.so.5
  libGL.so.1 -> found: /nix/store/f2j6cvbzys5a3hr4h6266wmdwvsdk6jp-libGL-1.0.0/lib/libGL.so.1
  libstdc++.so.6 -> found: /nix/store/zma4brilgnwffh3qm8n9215frfj0n10g-gcc-7.4.0-lib/lib/../lib64/libstdc++.so.6
setting RPATH to: /nix/store/lgpwsa2vy78nipc37bpsl38nha992mr9-libpulseaudio-12.2/lib:/nix/store/ydkvwzfq5qjgcs9zj1msrkvxhyqwggcg-qtbase-5.>
searching for dependencies of /nix/store/c7az0vsj7a36jdcpzp0v9b0fbmr9vw2z-zoom-us-2.7.162522.0121/share/zoom-us/zoom
  libuuid.so.1 -> found: /nix/store/qswxiwzbl80c4b3krhnifyglprg415zx-util-linux-2.33.1/lib/libuuid.so.1
  libX11.so.6 -> found: /nix/store/z6nlq8k2ba0cs0n2q8fqwzckjki2whrw-libX11-1.6.7/lib/libX11.so.6
  libxcb.so.1 -> found: /nix/store/qi8s5srwx75l293drnlqvfb8mnhapxa4-libxcb-1.13.1/lib/libxcb.so.1
  libxcb-xfixes.so.0 -> found: /nix/store/qi8s5srwx75l293drnlqvfb8mnhapxa4-libxcb-1.13.1/lib/libxcb-xfixes.so.0
  libxcb-shape.so.0 -> found: /nix/store/qi8s5srwx75l293drnlqvfb8mnhapxa4-libxcb-1.13.1/lib/libxcb-shape.so.0
  libxcb-shm.so.0 -> found: /nix/store/qi8s5srwx75l293drnlqvfb8mnhapxa4-libxcb-1.13.1/lib/libxcb-shm.so.0
  libxcb-randr.so.0 -> found: /nix/store/qi8s5srwx75l293drnlqvfb8mnhapxa4-libxcb-1.13.1/lib/libxcb-randr.so.0
  libxcb-image.so.0 -> found: /nix/store/5xwpvcaa46l2xzr9ahc7p9d0l33x2ybl-xcb-util-image-0.4.0/lib/libxcb-image.so.0
  libxcb-keysyms.so.1 -> found: /nix/store/36jhcylqyfp0lpsm822hbxsj5g6lba2f-xcb-util-keysyms-0.4.0/lib/libxcb-keysyms.so.1
  libxcb-xtest.so.0 -> found: /nix/store/qi8s5srwx75l293drnlqvfb8mnhapxa4-libxcb-1.13.1/lib/libxcb-xtest.so.0
  libXfixes.so.3 -> found: /nix/store/kf9q21bg2bryl03q8jqd8gl58fn0sfp4-libXfixes-5.0.3/lib/libXfixes.so.3
  libglib-2.0.so.0 -> found: /nix/store/6i3zqxizaliin2j4ag7fh7adwywhmhch-glib-2.58.2/lib/libglib-2.0.so.0
  libdbus-1.so.3 -> found: /nix/store/i8sjz5xjcihqwwm9232mz6fcj718jnyl-dbus-1.12.12-lib/lib/libdbus-1.so.3
  libQt5WebEngineWidgets.so.5 -> found: /nix/store/rj8kdjc2digg548rvsi9n2llbpwrm4cl-qtwebengine-5.9.7/lib/libQt5WebEngineWidgets.so.5
  libQt5WebEngineCore.so.5 -> found: /nix/store/rj8kdjc2digg548rvsi9n2llbpwrm4cl-qtwebengine-5.9.7/lib/libQt5WebEngineCore.so.5
  libQt5Quick.so.5 -> found: /nix/store/y4sy7f4rxs2qyi9627xpj2f91hab18g1-qtdeclarative-5.9.7/lib/libQt5Quick.so.5
  libQt5PrintSupport.so.5 -> found: /nix/store/ydkvwzfq5qjgcs9zj1msrkvxhyqwggcg-qtbase-5.9.7/lib/libQt5PrintSupport.so.5
  libQt5Widgets.so.5 -> found: /nix/store/ydkvwzfq5qjgcs9zj1msrkvxhyqwggcg-qtbase-5.9.7/lib/libQt5Widgets.so.5
  libQt5Gui.so.5 -> found: /nix/store/ydkvwzfq5qjgcs9zj1msrkvxhyqwggcg-qtbase-5.9.7/lib/libQt5Gui.so.5
  libQt5WebChannel.so.5 -> found: /nix/store/rqvx0f3g2cdlv066z1jqj1ys5qcgvxbj-qtwebchannel-5.9.7/lib/libQt5WebChannel.so.5
  libQt5Qml.so.5 -> found: /nix/store/y4sy7f4rxs2qyi9627xpj2f91hab18g1-qtdeclarative-5.9.7/lib/libQt5Qml.so.5
  libQt5Network.so.5 -> found: /nix/store/ydkvwzfq5qjgcs9zj1msrkvxhyqwggcg-qtbase-5.9.7/lib/libQt5Network.so.5
  libQt5Script.so.5 -> found: /nix/store/qcxrirg55wsqlk2g269ajkzrn1y5z7av-zoom-us-qt-5.9.7/lib/libQt5Script.so.5
  libQt5DBus.so.5 -> found: /nix/store/ydkvwzfq5qjgcs9zj1msrkvxhyqwggcg-qtbase-5.9.7/lib/libQt5DBus.so.5
  libQt5Positioning.so.5 -> found: /nix/store/783fcjdrarz0kqzysrqnd5gxpy2r49ib-qtlocation-5.9.7/lib/libQt5Positioning.so.5
  libQt5Core.so.5 -> found: /nix/store/ydkvwzfq5qjgcs9zj1msrkvxhyqwggcg-qtbase-5.9.7/lib/libQt5Core.so.5
  libGL.so.1 -> found: /nix/store/f2j6cvbzys5a3hr4h6266wmdwvsdk6jp-libGL-1.0.0/lib/libGL.so.1
  libstdc++.so.6 -> found: /nix/store/zma4brilgnwffh3qm8n9215frfj0n10g-gcc-7.4.0-lib/lib/../lib64/libstdc++.so.6
setting RPATH to: /nix/store/lgpwsa2vy78nipc37bpsl38nha992mr9-libpulseaudio-12.2/lib:/nix/store/qswxiwzbl80c4b3krhnifyglprg415zx-util-linu>
@nix { "action": "setPhase", "phase": "postPatchMkspecs" }
postPatchMkspecs
```
Can you rebuild derivation, say, `nix-build '<nixpkgs>' -A zoom-us --check`? If it says that there is mismatch, then there was transient problem during building previous derivation. Fixing it up should consists of removing store path from nix store, and adding it back with `nix-build`(but I've never done this, so not sure)
