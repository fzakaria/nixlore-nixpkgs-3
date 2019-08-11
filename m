From: "Andrew Childs" <lorne@cons.org.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ec2-instance-connect: init at 1.0-9
Date: Sun, 11 Aug 2019 07:12:59 +0000
Message-ID: <66463.patch.ac5c21cbd6db@nixpkgs.nixlore.dev>
In-Reply-To: <66463@nixpkgs.nixlore.dev>
References: <66463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66463/commits/ac5c21cbd6db1e20a86babc93f3e917c43b9c583
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../security/ec2-instance-connect/default.nix | 54 +++++++++++++++++++
 .../ec2-instance-connect/fixup-bin-paths.sh   | 42 +++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 98 insertions(+)
 create mode 100644 pkgs/tools/security/ec2-instance-connect/default.nix
 create mode 100755 pkgs/tools/security/ec2-instance-connect/fixup-bin-paths.sh

diff --git a/pkgs/tools/security/ec2-instance-connect/default.nix b/pkgs/tools/security/ec2-instance-connect/default.nix
new file mode 100644
index 000000000000..41ae5a1ce1fe
--- /dev/null
+++ b/pkgs/tools/security/ec2-instance-connect/default.nix
@@ -0,0 +1,54 @@
+{ stdenv, fetchFromGitHub, lib, makeWrapper, which
+, bash, coreutils, gnugrep, gnused, gawk, curl, findutils
+, utillinux, openssl, openssh, cacert }:
+
+stdenv.mkDerivation rec {
+  pname = "ec2-instance-connect";
+  version = "1.0-9";
+
+  src = fetchFromGitHub {
+    owner = "aws";
+    repo = "aws-ec2-instance-connect-config";
+    rev = version;
+    sha256 = "1gw4shjpsp7pzmc76mynr6vfhay88gdn9dsmqg258225lwjwigrh";
+  };
+
+  installPhase = ''
+    mkdir $out
+    cp -r src/bin $out
+  '';
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildInputs = [
+    bash coreutils gnugrep gnused gawk curl findutils
+    utillinux openssl openssh
+  ];
+
+  fixupPhase = ''
+    # Most tools are called as /bin/$tool or /usr/bin/tool. This
+    # script replaces all such references with their versions from
+    # buildInputs.
+
+    $SHELL ${./fixup-bin-paths.sh} \
+      $out/bin \
+      ${which}/bin/which \
+      ${lib.escapeShellArg (lib.makeBinPath buildInputs)}
+
+    substituteInPlace $out/bin/eic_curl_authorized_keys \
+      --replace 'ca_path=/etc/ssl/certs' 'ca_path=/etc/ssl/certs/ca-bundle.crt'
+
+    # Some tools from coreutils (wc, rm, dirname) are referenced without
+    # an absolute path.
+    for script in $out/bin/*; do
+      wrapProgram "$script" --prefix PATH : ${lib.makeBinPath [ coreutils ]}
+    done
+  '';
+
+  meta = {
+    homepage = https://github.com/aws/aws-ec2-instance-connect-config;
+    description = "EC2 instance scripting to enable EC2 Instance Connect";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ thefloweringash ];
+  };
+}
diff --git a/pkgs/tools/security/ec2-instance-connect/fixup-bin-paths.sh b/pkgs/tools/security/ec2-instance-connect/fixup-bin-paths.sh
new file mode 100755
index 000000000000..a1d20b77be37
--- /dev/null
+++ b/pkgs/tools/security/ec2-instance-connect/fixup-bin-paths.sh
@@ -0,0 +1,42 @@
+#!/usr/bin/env bash
+set -euo pipefail
+
+script_dir=$1
+which=$2
+search_path=$3
+
+
+find_absolute_paths() {
+    grep -Ehr --only-matching '(/usr)?/bin/\w+' "$1" | sort | uniq
+}
+
+resolve_path() {
+    local search_path=$1
+    local bin=$2
+    local base resolved
+    base=$(basename "$bin")
+    # Use explicit which tool here to force shell builtins to be
+    # resolved via the search path. This matches upstream behaviour.
+    resolved=$(PATH="$search_path" $which "$base" 2>/dev/null || true)
+    if [ "$resolved" ]; then
+        echo "Resolved $base -> $resolved" >&2
+        echo "$resolved"
+    else
+        echo "Unable to find $base" >&2
+        exit 1
+    fi
+}
+
+mapfile -t replacements < <(
+    find_absolute_paths "$script_dir" | while read -r from; do
+        to=$(resolve_path "$search_path" "$from")
+        [ -z "$to" ] && exit 1
+        printf "%s\n" -e
+        echo "s^${from}\b^${to}^g"
+    done
+)
+
+mapfile -t targets < <(find "$script_dir" -type f)
+
+set -x
+sed -i "${replacements[@]}" "${targets[@]}"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f1d31a4ebbb1..88d4c8c06558 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -773,6 +773,8 @@ in
 
   dpt-rp1-py = callPackage ../tools/misc/dpt-rp1-py { };
 
+  ec2-instance-connect = callPackage ../tools/security/ec2-instance-connect { };
+
   ecdsautils = callPackage ../tools/security/ecdsautils { };
 
   sedutil = callPackage ../tools/security/sedutil { };
