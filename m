From: "Thomas Strobel" <4ZKTUB6TEP74PYJOPWIR013S2AV29YUBW5F9ZH2F4D5UMJUJ6S@hash.domains>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] init: nixup-tools
Date: Fri, 14 Aug 2015 12:40:13 +0000
Message-ID: <9250.patch.55dc7ac29b6d@nixpkgs.nixlore.dev>
In-Reply-To: <9250@nixpkgs.nixlore.dev>
References: <9250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9250/commits/55dc7ac29b6d6f59efe430b65c2636fa17c88eae
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/misc/nixup-tools/default.nix | 17 ++++
 pkgs/applications/misc/nixup-tools/nixup.sh   | 84 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 103 insertions(+)
 create mode 100644 pkgs/applications/misc/nixup-tools/default.nix
 create mode 100644 pkgs/applications/misc/nixup-tools/nixup.sh

diff --git a/pkgs/applications/misc/nixup-tools/default.nix b/pkgs/applications/misc/nixup-tools/default.nix
new file mode 100644
index 000000000000..ca509b5178a4
--- /dev/null
+++ b/pkgs/applications/misc/nixup-tools/default.nix
@@ -0,0 +1,17 @@
+{ stdenv, coreutils, gnused, nix }:
+
+stdenv.mkDerivation rec {
+  name = "nixup-${version}";
+  version = "0.0.1";
+
+  buildCommand = ''
+    mkdir -p $out/bin
+    shell=${stdenv.shell}
+    export coreutils=${coreutils}
+    export gnused=${gnused}
+    export nix=${nix}
+    substituteAll ${./nixup.sh} $out/bin/nixup
+    chmod +x $out/bin/nixup
+  '';
+}
+
diff --git a/pkgs/applications/misc/nixup-tools/nixup.sh b/pkgs/applications/misc/nixup-tools/nixup.sh
new file mode 100644
index 000000000000..2fa67bbbea56
--- /dev/null
+++ b/pkgs/applications/misc/nixup-tools/nixup.sh
@@ -0,0 +1,84 @@
+#! @shell@
+
+CONFIG_FILE=${XDG_CONFIG_HOME:-$HOME/.config}/nixup/packages.nix
+PACKAGE_NAME=$package
+
+ACTION=
+
+while [[ "$#" -gt 0 ]]; do
+    i="$1"; shift 1
+    case "$i" in
+      package)
+        j="$1"; shift 1
+        case "$j" in
+          install|remove)
+            ACTION="$i"-"$j"
+            PACKAGE_NAME="$1"; shift 1
+            ;;
+          *)
+            echo "$0: unknown option \`$j'"
+            exit 1
+            ;;
+        esac
+        ;;
+      switch|build)
+        ACTION="$i"
+        ;;
+      *)
+        echo "$0: unknown command \`$i'"
+        exit 1
+        ;;
+    esac
+done
+
+if [ "$ACTION" = "switch" ]; then
+    ${NIXUP_API:?}/bin/nixup-rebuild switch
+fi
+
+if [ "$ACTION" = "build" ]; then
+    ${NIXUP_API:?}/bin/nixup-rebuild build
+fi
+
+if [ "$ACTION" = "package-remove" ]; then
+    if [[ -e $CONFIG_FILE ]]; then
+        @gnused@/bin/sed -n "/^$PACKAGE_NAME\$/q 1" "$CONFIG_FILE"
+        if [[ $? == 1 ]]; then
+            echo "Removing $PACKAGE_NAME..."
+            @gnused@/bin/sed -i "/^$PACKAGE_NAME\$/d" "$CONFIG_FILE"
+            @gnused@/bin/sed -i '/^[[:space:]]*$/d' "$CONFIG_FILE"
+            ${NIXUP_API:?}/bin/nixup-rebuild switch
+        else
+            echo "ERROR: $PACKAGE_NAME is not installed!"
+            exit 1
+        fi
+    else
+        echo "ERROR: $PACKAGE_NAME is not installed!"
+        exit 1
+    fi
+fi
+
+
+if [[ "$ACTION" = "package-install" ]]; then
+    isAvailable=$(@nix@/bin/nix-instantiate --eval -E "builtins.hasAttr \"$PACKAGE_NAME\" (import <nixpkgs> {})")
+    if [[ "$isAvailable" == "false" ]]; then
+        echo "ERROR: Package is not available."
+        exit 1
+    fi
+    if [[ -e $CONFIG_FILE ]]; then
+        @gnused@/bin/sed -n "/^$PACKAGE_NAME\$/q 1" "$CONFIG_FILE"
+        if [ $? == 0 ]; then
+            echo "Installing $PACKAGE_NAME..."
+            echo "$PACKAGE_NAME" >> "$CONFIG_FILE"
+            @gnused@/bin/sed -i '/^[[:space:]]*$/d' "$CONFIG_FILE"
+            ${NIXUP_API:?}/bin/nixup-rebuild switch
+        else
+            echo "WARNING: $PACKAGE_NAME is already installed!"
+            exit 1
+        fi
+    else
+        @coreutils@/bin/mkdir -p "$(dirname "$CONFIG_FILE")"
+        echo "Installing $PACKAGE_NAME..."
+        echo "$PACKAGE_NAME" > "$CONFIG_FILE"
+        ${NIXUP_API:?}/bin/nixup-rebuild switch
+    fi
+fi
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 13d168b1f8c0..bddf86d86375 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3056,6 +3056,8 @@ with pkgs;
 
   ninka = callPackage ../development/tools/misc/ninka { };
 
+  nixup-tools = callPackage ../applications/misc/nixup-tools { };
+
   nodejs = hiPrio nodejs-6_x;
 
   nodejs-slim = nodejs-slim-6_x;
