From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stracer: init at 1.1.0
Date: Thu, 16 Jan 2020 08:12:32 +0000
Message-ID: <77808.patch.8d3e9223ea1f@nixpkgs.nixlore.dev>
In-Reply-To: <77808@nixpkgs.nixlore.dev>
References: <77808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77808/commits/8d3e9223ea1f2d27a6d8cc844230ed2d450b9aca
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/stacer/default.nix | 32 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/tools/admin/stacer/default.nix

diff --git a/pkgs/tools/admin/stacer/default.nix b/pkgs/tools/admin/stacer/default.nix
new file mode 100644
index 000000000000..65673dae92c3
--- /dev/null
+++ b/pkgs/tools/admin/stacer/default.nix
@@ -0,0 +1,32 @@
+{ lib, mkDerivation, fetchFromGitHub
+, cmake
+, qtcharts
+, qttools
+}:
+
+mkDerivation rec {
+  pname = "stacer";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "oguzhaninan";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "0qndzzkbq6abapvwq202kva8j619jdn9977sbqmmfs9zkjz4mbsd";
+  };
+
+  nativeBuildInputs = [ cmake qttools ];
+
+  buildInputs = [ qtcharts ];
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    description = "Linux System Optimizer and Monitoring";
+    homepage = "https://github.com/oguzhaninan/Stacer";
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ jonringer ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d84f18969f07..516794ca8ee4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2044,6 +2044,8 @@ in
 
   staccato = callPackage ../tools/text/staccato { };
 
+  stacer = libsForQt5.callPackage ../tools/admin/stacer { };
+
   stagit = callPackage ../development/tools/stagit { };
 
   step-ca = callPackage ../tools/security/step-ca { };
