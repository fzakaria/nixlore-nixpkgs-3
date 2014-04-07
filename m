From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/17] Remove oracleXE
Date: Mon, 07 Apr 2014 14:14:07 +0000
Message-ID: <2160.patch.0c05b7194c53@nixpkgs.nixlore.dev>
In-Reply-To: <2160@nixpkgs.nixlore.dev>
References: <2160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2160/commits/0c05b7194c53edf75b30850fc034c340b0b06357
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

requireFile should not be used in nixpkgs
---
 pkgs/servers/sql/oracle-xe/default.nix | 83 --------------------------
 pkgs/top-level/all-packages.nix        |  2 -
 2 files changed, 85 deletions(-)
 delete mode 100644 pkgs/servers/sql/oracle-xe/default.nix

diff --git a/pkgs/servers/sql/oracle-xe/default.nix b/pkgs/servers/sql/oracle-xe/default.nix
deleted file mode 100644
index 57ff50175bb5..000000000000
--- a/pkgs/servers/sql/oracle-xe/default.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{ stdenv, makeWrapper, requireFile, patchelf, rpm, cpio, libaio }:
-
-assert stdenv.system == "x86_64-linux";
-
-with stdenv.lib;
-
-stdenv.mkDerivation rec {
-  name = "oracle-xe-${version}";
-  version = "11.2.0";
-
-  src = requireFile {
-    name = "${name}-1.0.x86_64.rpm";
-    sha256 = "0s2jj2xn56v5ys6hxb7l7045hw9c1mm1lhj4p2fvqbs02kqchab6";
-
-    url = "http://www.oracle.com/technetwork/"
-        + "products/express-edition/downloads/";
-  };
-
-  buildInputs = [ makeWrapper ];
-
-  unpackCmd = ''
-    (mkdir -p "${name}" && cd "${name}" &&
-      ${rpm}/bin/rpm2cpio "$curSrc" | ${cpio}/bin/cpio -id)
-  '';
-
-  buildPhase = let
-    libs = makeLibraryPath [ libaio ];
-  in ''
-    basedir="u01/app/oracle/product/${version}/xe"
-    cat > "$basedir/network/admin/listener.ora" <<SQL
-    # listener.ora Network Configuration File:
-
-    SID_LIST_LISTENER =
-      (SID_LIST =
-        (SID_DESC =
-          (SID_NAME = PLSExtProc)
-          (ORACLE_HOME = ''${out}/libexec/oracle)
-          (PROGRAM = extproc)
-        )
-      )
-
-    LISTENER =
-      (DESCRIPTION_LIST =
-        (DESCRIPTION =
-          (ADDRESS = (PROTOCOL = IPC)(KEY = EXTPROC_FOR_XE))
-          (ADDRESS = (PROTOCOL = TCP)(HOST = %hostname%)(PORT = %port%))
-        )
-      )
-
-    DEFAULT_SERVICE_LISTENER = (XE)
-    SQL
-
-    find u01 \
-      \( -name '*.sh' \
-      -o -path "$basedir/bin/*" \
-      \) -print -exec "${patchelf}/bin/patchelf" \
-           --interpreter "$(cat "$NIX_GCC/nix-support/dynamic-linker")" \
-           --set-rpath "${libs}:$out/libexec/oracle/lib" \
-           --force-rpath '{}' \;
-  '';
-
-  dontStrip = true;
-  dontPatchELF = true;
-
-  installPhase = ''
-    mkdir -p "$out/libexec"
-    cp -r "u01/app/oracle/product/${version}/xe" "$out/libexec/oracle"
-
-    for i in "$out/libexec/oracle/bin"/*; do
-      makeWrapper "$i" "$out/bin/''${i##*/}" \
-        --set ORACLE_HOME "$out/libexec/oracle" \
-        --set ORACLE_SID XE \
-        --set NLS_LANG '$("'"$out"'/libexec/oracle/bin/nls_lang.sh")' \
-        --prefix PATH : "$out/libexec/oracle/bin"
-    done
-  '';
-
-  meta = {
-    description = "Oracle Database Express Edition";
-    homepage = "http://www.oracle.com/technetwork/products/express-edition/";
-    license = licenses.unfree;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c6d447c64ceb..a34976532f98 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6515,8 +6515,6 @@ let
 
   openfire = callPackage ../servers/xmpp/openfire { };
 
-  oracleXE = callPackage ../servers/sql/oracle-xe { };
-
   OVMF = callPackage ../applications/virtualization/OVMF { };
 
   postgresql = postgresql92;
