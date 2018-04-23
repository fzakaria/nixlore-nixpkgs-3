From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] systemd: cherry-pick 848e863acc51ecfb0f3955c498874588201d9130
Date: Mon, 23 Apr 2018 14:13:07 +0000
Message-ID: <39369.patch.00dca0ef63d7@nixpkgs.nixlore.dev>
In-Reply-To: <39369@nixpkgs.nixlore.dev>
References: <39369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39369/commits/00dca0ef63d7d91f1d2a2e59fbfa13f80a1ca81e
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes build after bump of libgpg-error from 1.27 to 1.28.
---
 pkgs/os-specific/linux/systemd/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index fc72728cbabe..30f4db226a39 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -27,6 +27,11 @@ in stdenv.mkDerivation rec {
     sha256 = "077svfs2xy3g30s62q69wcv5pb9vfhzh8i7lhfri73vvhwbpzd5q";
   };
 
+  patches = [ (fetchpatch {
+    url = https://github.com/systemd/systemd/commit/848e863acc51ecfb0f3955c498874588201d9130.patch;
+    sha256 = "0vi24xbv4n9dfnlwqz2cnd7s2lqpi2s9z11ayp9mrp4qkyglh5zi";
+  }) ];
+
   outputs = [ "out" "lib" "man" "dev" ];
 
   nativeBuildInputs =
