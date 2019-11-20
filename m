From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (discussion) gnunet package: uncontrolled patching of localhost to 127.0.0.1 has sideeffects
Date: Wed, 20 Nov 2019 01:46:59 +0000
Message-ID: <73793.c555797560@nixpkgs.nixlore.dev>
In-Reply-To: <73793@nixpkgs.nixlore.dev>
References: <73793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73793#issuecomment-555797560
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://github.com/NixOS/nixpkgs/commit/bfb476c7d622d4d86142524974b4afb3c15bcc04 it is being patched to allow running tests in the builder chroot. But we are not running the tests there anyway due to other failures. I would just drop the whole checking code.
```patch
--- a/pkgs/applications/networking/p2p/gnunet/default.nix
+++ b/pkgs/applications/networking/p2p/gnunet/default.nix
@@ -21,31 +21,6 @@ stdenv.mkDerivation rec {
     sqlite zlib libpulseaudio libopus libogg jansson
   ];
 
-  preConfigure = ''
-    # Brute force: since nix-worker chroots don't provide
-    # /etc/{resolv.conf,hosts}, replace all references to `localhost'
-    # by their IPv4 equivalent.
-    find . \( -name \*.c -or -name \*.conf \) | \
-      xargs sed -ie 's|\<localhost\>|127.0.0.1|g'
-
-    # Make sure the tests don't rely on `/tmp', for the sake of chroot
-    # builds.
-    find . \( -iname \*test\*.c -or -name \*.conf \) | \
-      xargs sed -ie "s|/tmp|$TMPDIR|g"
-
-    sed -ie 's|@LDFLAGS@|@LDFLAGS@ $(Z_LIBS)|g' \
-      src/regex/Makefile.in \
-      src/fs/Makefile.in
-  '';
-
-  # unfortunately, there's still a few failures with impure tests
-  doCheck = false;
-  checkPhase = ''
-    export GNUNET_PREFIX="$out"
-    export PATH="$out/bin:$PATH"
-    make -k check
-  '';
-
   meta = with stdenv.lib; {
     description = "GNU's decentralized anonymous and censorship-resistant P2P framework";
 
```
The [`z_libs` fix](https://github.com/NixOS/nixpkgs/pull/16714) does not appear to be necessary either.

----

It would be nice if gnunet provided test suite that we could install and run in a VM, something like https://wiki.gnome.org/Initiatives/GnomeGoals/InstalledTests that many Freedesktop projects offer. We even support multi VM tests (e.g. https://github.com/NixOS/nixpkgs/blob/91b02cd86b09bdd3549663e81883a2c3a7e11961/nixos/tests/etcd-cluster.nix#L104-L156).

Alternately, `make check` could allow skipping tests that require features that are not available in our chroot.

cc maintainer @vrthra
