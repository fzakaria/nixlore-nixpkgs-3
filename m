From: "Pradeep Chhetri" <pradeep.chhetri89@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] awless: init at 0.0.13
Date: Thu, 16 Feb 2017 19:21:51 +0000
Message-ID: <22879.patch.22c167f0d0c3@nixpkgs.nixlore.dev>
In-Reply-To: <22879@nixpkgs.nixlore.dev>
References: <22879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22879/commits/22c167f0d0c3717e9d127a5db36bf8f7d7207510
X-GitHub-Login: pradeepchhetri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/awless/default.nix | 24 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/tools/virtualization/awless/default.nix

diff --git a/pkgs/tools/virtualization/awless/default.nix b/pkgs/tools/virtualization/awless/default.nix
new file mode 100644
index 000000000000..afc45a2d5a75
--- /dev/null
+++ b/pkgs/tools/virtualization/awless/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, lib, buildGoPackage, fetchFromGitHub }:
+
+buildGoPackage rec {
+  name = "awless-${version}";
+  version = "0.0.13";
+  rev = "${version}";
+
+  goPackagePath = "github.com/wallix/awless";
+
+  src = fetchFromGitHub {
+    inherit rev;
+    owner = "wallix";
+    repo = "awless";
+    sha256 = "045n4r2mk40pjggsfcjlxni6q4arybs9x9raghqb9n8dyfg9v5kv";
+  };
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/wallix/awless/;
+    description = "A Mighty CLI for AWS";
+    platforms = platforms.linux ++ platforms.darwin;
+    license = licenses.asl20;
+    maintainers = with maintainers; [ pradeepchhetri ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f135d5edaf76..5b00c935971b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -460,6 +460,8 @@ with pkgs;
 
   azure-vhd-utils  = callPackage ../tools/misc/azure-vhd-utils { };
 
+  awless = callPackage ../tools/virtualization/awless { };
+
   ec2_api_tools = callPackage ../tools/virtualization/ec2-api-tools { };
 
   ec2_ami_tools = callPackage ../tools/virtualization/ec2-ami-tools { };
