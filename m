From: "Michael Eden" <themichaeleden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasma-chili: init at 0.5.5
Date: Sat, 05 Oct 2019 21:41:38 +0000
Message-ID: <70495.patch.0290d1b1d638@nixpkgs.nixlore.dev>
In-Reply-To: <70495@nixpkgs.nixlore.dev>
References: <70495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70495/commits/0290d1b1d6386b902d146e202bc4fd77fe882f54
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/chili/plasma-chili.nix | 31 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/data/themes/chili/plasma-chili.nix

diff --git a/pkgs/data/themes/chili/plasma-chili.nix b/pkgs/data/themes/chili/plasma-chili.nix
new file mode 100644
index 000000000000..4efba9483a33
--- /dev/null
+++ b/pkgs/data/themes/chili/plasma-chili.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  pname = "plasma-chili";
+  version = "0.5.5";
+
+  src = fetchFromGitHub {
+    owner = "MarianArlt";
+    repo = "kde-plasma-chili";
+    rev = "${version}";
+    sha256 = "17pkxpk4lfgm14yfwg6rw6zrkdpxilzv90s48s2hsicgl3vmyr3x";
+  };
+
+  installPhase = ''
+    mkdir -p $out/share/sddm/themes/plasma-chili
+    mv * $out/share/sddm/themes/plasma-chili/
+  '';
+
+  meta = with stdenv.lib; {
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ illegalprime ];
+    homepage = https://github.com/MarianArlt/sddm-chili;
+    description = "The chili login theme for SDDM";
+    longDescription = ''
+      Chili is hot, just like a real chili!
+      Spice up the login experience for your users, your family and yourself.
+      Chili reduces all the clutter and leaves you with a clean,
+      easy to use, login interface with a modern yet classy touch.
+    '';
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aced699a041e..e852178aa6fe 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17101,6 +17101,8 @@ in
 
   plano-theme = callPackage ../data/themes/plano { };
 
+  plasma-chili-theme = callPackage ../data/themes/chili/plasma-chili.nix {};
+
   plata-theme = callPackage ../data/themes/plata {
     inherit (mate) marco;
   };
