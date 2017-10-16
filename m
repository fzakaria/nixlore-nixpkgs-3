From: "habemus-papadum" <habemus-papadum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ihaskell on mac 10.12.6
Date: Mon, 16 Oct 2017 13:59:52 +0000
Message-ID: <30474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30474
X-GitHub-Login: habemus-papadum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Hi I am trying to install IHaskell on MacOs via the steps described on its github page, but the installation fails.   
I inquired about this at gibiansky/IHaskell#762, and it was suggested I post here. 

### Steps to reproduce

When I try:
`nix-build release.nix --arg packages "haskellPackages: [ haskellPackages.lens ]" build`

I receive the following error:

````
mzzdq48i6cii5d-qtbase-opensource-src-5.9.2.tar.xz
[4 of 7] Compiling IHaskell.IPython.Message.Parser ( src/IHaskell/IPython/Message/Parser.hs, dist/build/IHaskell/IPython/Message/Parser.o )
source root is qtbase-opensource-src-5.9.2
setting SOURCE_DATE_EPOCH to timestamp 1507100877 of file qtbase-opensource-src-5.9.2/include/QtXml/qtxmlversion.h
patching sources
applying patch /nix/store/hmpbmf00vyjclqmm73mz4z07jmmnqxv9-dlopen-resolv.patch
patching file src/network/kernel/qdnslookup_unix.cpp
patching file src/network/kernel/qhostinfo_unix.cpp
applying patch /nix/store/2y8p8svarbcdrfnlnrmc3psb1ic4m855-tzdir.patch
patching file src/corelib/tools/qtimezoneprivate_tz.cpp
Hunk #2 succeeded at 649 (offset 2 lines).
applying patch /nix/store/pnqks1sj7bqah07zzkqjb03lc7a2v90a-dlopen-libXcursor.patch
patching file src/plugins/platforms/xcb/qxcbcursor.cpp
Hunk #1 succeeded at 311 with fuzz 1.
applying patch /nix/store/11c00rqzn7zsnhak1cldblgcp16zk33y-library-paths.patch
patching file src/corelib/kernel/qcoreapplication.cpp
applying patch /nix/store/dzxmdpzgzb6qpasss4h8f361afhsishy-libressl.patch
patching file src/network/ssl/qsslcontext_openssl.cpp
applying patch /nix/store/qfpc406xpz4wza58j76h5nxi5gvkg7h9-dlopen-gl.patch
patching file src/plugins/platforms/xcb/gl_integrations/xcb_glx/qglxintegration.cpp
applying patch /nix/store/l1cjkxn6z5knvwy2ng4y7rnia7mjlhax-compose-search-path.patch
patching file src/plugins/platforminputcontexts/compose/generator/qtablegenerator.cpp
applying patch /nix/store/29scb1pdsmnlryamvjy8ayhd1czsqs19-cmake-paths.patch
patching file mkspecs/features/data/cmake/Qt5BasicConfig.cmake.in
Hunk #1 succeeded at 9 with fuzz 1.
patching file src/gui/Qt5GuiConfigExtras.cmake.in
patching file src/widgets/Qt5WidgetsConfigExtras.cmake.in
patching file src/corelib/Qt5CoreConfigExtras.cmake.in
patching file src/corelib/Qt5CoreConfigExtrasMkspecDirForInstall.cmake.in
patching file src/corelib/Qt5CoreConfigExtrasMkspecDir.cmake.in
patching file src/dbus/Qt5DBusConfigExtras.cmake.in
patching file mkspecs/features/data/cmake/Qt5PluginTarget.cmake.in
patching file mkspecs/features/create_cmake.prf
applying patch /nix/store/1pzchcx7akldic0wnglg670lj0a1y006-qgtk-env.patch
patching file src/plugins/platformthemes/gtk3/main.cpp
applying patch /nix/store/hpc8973q7j9gjs1zj3ls4mw63zkijs1h-mkspecs-common-mac.patch
patching file mkspecs/common/mac.conf
applying patch /nix/store/is461chb1myr62ry34w69b6764af254w-mkspecs-features-mac.patch
patching file mkspecs/features/mac/default_post.prf
Hunk #1 FAILED at 24.
1 out of 1 hunk FAILED -- saving rejects to file mkspecs/features/mac/default_post.prf.rej
patching file mkspecs/features/mac/default_pre.prf
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file mkspecs/features/mac/default_pre.prf.rej
patching file mkspecs/features/mac/sdk.prf
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file mkspecs/features/mac/sdk.prf.rej
builder for ‘/nix/store/jinbf4rnf19yn4ngc2r8n07zmdacnsgn-qtbase-5.9.2.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/zbs06kx763j7a48j82qf4wkabn73s1xa-python3.6-PyQt-5.9.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/xswb425bsil9q1m583v5vnbyy90diyzn-python3-3.6.2-env.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/4v61313i2xqv5x4ksryjnxbm7s074qs6-ihaskell-with-packages.drv’: 1 dependencies couldn't be built
````  
I'm not sure how to proceed, and any help for be appreciated.  Please let me know what more information I can provide.

Thanks, nehal


## Technical details

* Nix version: (run `nix-env --version`)
nix-env (Nix) 1.11.15

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30474
