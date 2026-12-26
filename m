From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ida-pro: 9.2.250908 -> 9.5.261026
Date: Sat, 26 Dec 2026 08:30:59 +0000
Message-ID: <599610.c8088711417@nixpkgs.nixlore.dev>
In-Reply-To: <599610@nixpkgs.nixlore.dev>
References: <599610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599610#issuecomment-8088711417
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226083059.GodfoUpfz5BJhK6ih2kwkvioaB1cdIv6n72KmEGLGWw@z>

Doesn't launch on nixos 27.05pre1143916.23bf3288d87f:
```
qt.core.plugin.factoryloader: checking directory path "/nix/store/cf8czvp0qg48xxsdk2xcyiv26cliv5kj-ida-pro-9.5.261026/opt/platforms" ...
qt.core.library: "/nix/store/44dmyz96ha7sdj8rvphjvaky701h087p-qtbase-6.12.1/lib/qt-6/plugins/platforms/libqwayland.so" cannot load: Cannot load library /nix/store/44dmyz96ha7sdj8rvphjvaky701h087p-qtbase-6.12.1/lib/qt-6/plugins/platforms/libqwayland.so: /nix/store/44dmyz96ha7sdj8rvphjvaky701h087p-qtbase-6.12.1/lib/qt-6/plugins/platforms/libqwayland.so: undefined symbol: _ZTI26QPlatformIntegrationPlugin, version Qt_6_PRIVATE_API
qt.core.plugin.loader: QLibraryPrivate::loadPlugin failed on "/nix/store/44dmyz96ha7sdj8rvphjvaky701h087p-qtbase-6.12.1/lib/qt-6/plugins/platforms/libqwayland.so" : "Cannot load library /nix/store/44dmyz96ha7sdj8rvphjvaky701h087p-qtbase-6.12.1/lib/qt-6/plugins/platforms/libqwayland.so: /nix/store/44dmyz96ha7sdj8rvphjvaky701h087p-qtbase-6.12.1/lib/qt-6/plugins/platforms/libqwayland.so: undefined symbol: _ZTI26QPlatformIntegrationPlugin, version Qt_6_PRIVATE_API"
qt.qpa.plugin: Could not load the Qt platform plugin "wayland" in "" even though it was found.
qt.core.library: "/nix/store/44dmyz96ha7sdj8rvphjvaky701h087p-qtbase-6.12.1/lib/qt-6/plugins/platforms/libqxcb.so" cannot load: Cannot load library /nix/store/44dmyz96ha7sdj8rvphjvaky701h087p-qtbase-6.12.1/lib/qt-6/plugins/platforms/libqxcb.so: /nix/store/44dmyz96ha7sdj8rvphjvaky701h087p-qtbase-6.12.1/lib/qt-6/plugins/platforms/libqxcb.so: undefined symbol: _ZTI26QPlatformIntegrationPlugin, version Qt_6_PRIVATE_API
qt.core.plugin.loader: QLibraryPrivate::loadPlugin failed on "/nix/store/44dmyz96ha7sdj8rvphjvaky701h087p-qtbase-6.12.1/lib/qt-6/plugins/platforms/libqxcb.so" : "Cannot load library /nix/store/44dmyz96ha7sdj8rvphjvaky701h087p-qtbase-6.12.1/lib/qt-6/plugins/platforms/libqxcb.so: /nix/store/44dmyz96ha7sdj8rvphjvaky701h087p-qtbase-6.12.1/lib/qt-6/plugins/platforms/libqxcb.so: undefined symbol: _ZTI26QPlatformIntegrationPlugin, version Qt_6_PRIVATE_API"
qt.qpa.plugin: From 6.5.0, xcb-cursor0 or libxcb-cursor0 is needed to load the Qt xcb platform plugin.
qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: eglfs, linuxfb, minimal, minimalegl, offscreen, vkkhrdisplay, vnc, wayland-brcm, wayland-egl, wayland, xcb.
```
