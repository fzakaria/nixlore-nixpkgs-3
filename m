From: "Tristan Helmich (omniIT)" <tristan.helmich@omniit.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] what: init at 0.5.1
Date: Mon, 30 Dec 2019 13:08:07 +0000
Message-ID: <76694.patch.d84e6e591a9d@nixpkgs.nixlore.dev>
In-Reply-To: <76694@nixpkgs.nixlore.dev>
References: <76694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76694/commits/d84e6e591a9d55cd60e9465a5754402d80250ee8
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/what/default.nix | 24 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/tools/networking/what/default.nix

diff --git a/pkgs/tools/networking/what/default.nix b/pkgs/tools/networking/what/default.nix
new file mode 100644
index 000000000000..38c9362a26a8
--- /dev/null
+++ b/pkgs/tools/networking/what/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchFromGitHub, rustPlatform }:
+
+with rustPlatform;
+
+buildRustPackage rec {
+  pname = "what";
+  version = "0.5.1";
+
+  cargoSha256 = "1rixpljqddwhryddzni5l6m4sjyn1krrj0ig0rzc701am7srhg3a";
+
+  src = fetchFromGitHub {
+    owner = "imsnif";
+    repo = "what";
+    rev = "${version}";
+    sha256 = "1q926w6c4hhf6gim6dn3jfcibgj5zbsgwnf5crmh8wv6a8fg6pxg";
+  };
+
+  meta = with stdenv.lib; {
+    description = "A CLI utility for displaying current network utilization by process, connection and remote IP/hostname";
+    homepage = https://github.com/imsnif/what;
+    license = licenses.mit;
+    maintainers = with maintainers; [ fadenb ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 921557ecd9c6..640142715fb1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10663,6 +10663,8 @@ in
 
   vtable-dumper = callPackage ../development/tools/misc/vtable-dumper { };
 
+  what = callPackage ../tools/networking/what { };
+
   whatstyle = callPackage ../development/tools/misc/whatstyle {
     inherit (llvmPackages) clang-unwrapped;
   };
