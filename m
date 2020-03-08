From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nemu: init at 2.6.0
Date: Sun, 08 Mar 2020 08:50:22 +0000
Message-ID: <82004.rc389348861@nixpkgs.nixlore.dev>
In-Reply-To: <82004.patch.302773e58051@nixpkgs.nixlore.dev>
References: <82004@nixpkgs.nixlore.dev> <82004.patch.302773e58051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82004#discussion_r389348861
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nemu/default.nix b/pkgs/applications/misc/nemu/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    ++ (lib.optional saveVMSupport "-DNM_SAVEVM_SNAPSHOTS=ON")
> +    ++ (lib.optional withVNCClientSupport "-DNM_WITH_VNC_CLIENT=ON")
> +    ++ (lib.optional withSpice "-DNM_WITH_SPICE=ON")
> +    ++ (lib.optional withNetworkMap "-DNM_WITH_NETWORK_MAP=ON")
> +    ++ (lib.optional withDbus "-DNM_WITH_DBUS=ON")
> +    ;
> +
> +  installPhase = ''

Upstream doesn't know how to write `CMakeLists.txt`. The following warning messages in `configurePhase` indicate this:

```
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_CXX_COMPILER
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_INSTALL_BINDIR
    CMAKE_INSTALL_DOCDIR
    CMAKE_INSTALL_INCLUDEDIR
    CMAKE_INSTALL_INFODIR
    CMAKE_INSTALL_LIBDIR
    CMAKE_INSTALL_LIBEXECDIR
    CMAKE_INSTALL_LOCALEDIR
    CMAKE_INSTALL_MANDIR
    CMAKE_INSTALL_OLDINCLUDEDIR
    CMAKE_INSTALL_SBINDIR
```

And it's notable when reading this:

https://github.com/nemuTUI/nemu/blob/1633a9ecb2b9b036a01a5dbeddb21787680064ec/CMakeLists.txt#L24-L36

I say - report this upstream and once fixed, use a `fetchpatch` remove the `installPhase` override.
