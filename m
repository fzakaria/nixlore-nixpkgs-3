From: "(cdep)illabout" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] Add a derivation that downloads the virtualbox extension pack.
Date: Sat, 11 Aug 2018 12:50:20 +0000
Message-ID: <44896.patch.8ccfb99ac074@nixpkgs.nixlore.dev>
In-Reply-To: <44896@nixpkgs.nixlore.dev>
References: <44896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44896/commits/8ccfb99ac07476a7d73518944c983d0fdc30643f
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/virtualbox/extpack.nix     | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/applications/virtualization/virtualbox/extpack.nix

diff --git a/pkgs/applications/virtualization/virtualbox/extpack.nix b/pkgs/applications/virtualization/virtualbox/extpack.nix
new file mode 100644
index 000000000000..f7a44d37e31b
--- /dev/null
+++ b/pkgs/applications/virtualization/virtualbox/extpack.nix
@@ -0,0 +1,25 @@
+{stdenv, fetchurl, lib}:
+
+with lib;
+
+let extpackRev = "123301";
+    version = "5.2.14";
+in
+stdenv.mkDerivation rec {
+  name = "Oracle_VM_VirtualBox_Extension_Pack-${version}-${toString extpackRev}.vbox-extpack";
+  src = fetchurl {
+    url = "http://download.virtualbox.org/virtualbox/${version}/${name}";
+    sha256 = "d90c1b0c89de19010f7c7fe7a675ac744067baf29a9966b034e97b5b2053b37e";
+  };
+
+  installPhase = "cp -r . $out";
+  phases = ["installPhase"];
+
+  meta = {
+    description = "Oracle Extension pack for VirtualBox";
+    license = licenses.virtualbox-puel;
+    homepage = https://www.virtualbox.org/;
+    maintainers = with maintainers; [ flokli sander cdepillabout ];
+    platforms = [ "x86_64-linux" "i686-linux" ];
+  };
+}
