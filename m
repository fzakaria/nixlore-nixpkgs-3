From: "Chris Martin" <ch.martin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ledger-udev-rules: init
Date: Thu, 03 May 2018 22:40:05 +0000
Message-ID: <39950.patch.0e390bc2df33@nixpkgs.nixlore.dev>
In-Reply-To: <39950@nixpkgs.nixlore.dev>
References: <39950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39950/commits/0e390bc2df3308a1964a1baf7b56f00d409baed2
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/ledger-udev-rules/default.nix       | 25 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/os-specific/linux/ledger-udev-rules/default.nix

diff --git a/pkgs/os-specific/linux/ledger-udev-rules/default.nix b/pkgs/os-specific/linux/ledger-udev-rules/default.nix
new file mode 100644
index 000000000000..1c9662f53660
--- /dev/null
+++ b/pkgs/os-specific/linux/ledger-udev-rules/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchFromGitHub, bash }:
+stdenv.mkDerivation rec {
+  name = "ledger-udev-rules";
+
+  src = fetchFromGitHub {
+    owner = "LedgerHQ";
+    repo = "udev-rules";
+    rev = "681cd1346f2dd5bc3ab19a7985caabbc97e1861b";
+    sha256 = "0g9xb98mpv4rimqbcaqs3qcdqalf6v1h1wjcafgbx9vslz9x4a14";
+  };
+
+  installPhase = ''
+    mkdir --parents "$out/lib/udev/rules.d"
+    cat add_udev_rules.sh | grep echo | sed "s_/etc_$out/lib_" | sed "s_hw1_ledger_" | sed 's_MODE=\\"0660\\",__' | sed 's_GROUP=\\"plugdev\\"_TAG+=\\"uaccess\\"_' > install.sh
+    ${bash}/bin/bash install.sh
+  '';
+
+  meta = with stdenv.lib; {
+    inherit (src.meta) homepage;
+    description = "udev rules to support Ledger devices";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ chris-martin ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4d71cadb31b3..cc83ba967ab2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14427,6 +14427,8 @@ with pkgs;
 
   league-of-moveable-type = callPackage ../data/fonts/league-of-moveable-type {};
 
+  ledger-udev-rules = callPackage ../os-specific/linux/ledger-udev-rules { };
+
   inherit (callPackages ../data/fonts/redhat-liberation-fonts { })
     liberation_ttf_v1_from_source
     liberation_ttf_v1_binary
