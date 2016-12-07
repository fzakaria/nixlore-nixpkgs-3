From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] msodbcsql: fix path that links to /opt via .so hack
Date: Wed, 07 Dec 2016 01:13:02 +0000
Message-ID: <20960.patch.871f4314b4dd@nixpkgs.nixlore.dev>
In-Reply-To: <20960@nixpkgs.nixlore.dev>
References: <20960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20960/commits/871f4314b4dd7aedf5050a74710d30d0872a913b
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It’s a pretty dirty hack, but the resulting modified .so seems to work just
fine. Somebody should lobby Microsoft about open-sourcing the damn thing.
---
 .../libraries/odbc/msodbcsql/default.nix         | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/development/libraries/odbc/msodbcsql/default.nix b/pkgs/development/libraries/odbc/msodbcsql/default.nix
index 15cd86866074..261745d0b1da 100644
--- a/pkgs/development/libraries/odbc/msodbcsql/default.nix
+++ b/pkgs/development/libraries/odbc/msodbcsql/default.nix
@@ -41,6 +41,22 @@ stdenv.mkDerivation rec {
           else warn "Only unixODBC-MSSQL is supported by msodbcsql, proceed at your own peril"
             [ odbcDriverManagerDrv ]))}" \
       $out/lib/libmsodbcsql.so
+
+    # Okay, this is pretty crazy. there is one path that links to /opt.
+    # We can’t have that. So we overwrite the path in the binary.
+    # There’s another string afterwards, but we just hope or the best.
+    OBJ="$out/lib/libmsodbcsql.so"
+    # we write a file with the needed path in it, ending with \0
+    echo -ne "$out/share/resources/en_US/\0" > path
+    # we find out the offset address with strings
+    OFFSET=$(${getBin binutils}/bin/strings -td "$OBJ" \
+      | grep /opt/microsoft/msodbcsql/share/resources/en_US/ \
+      | cut -d' ' -f1)
+    echo OFFSET $OFFSET
+    # let’s overwrite the path
+    dd if=path of="$OBJ" bs=$OFFSET seek=1 conv=notrunc
+    ls -la $OBJ
+    # done
   '';
 
   passthru = {
