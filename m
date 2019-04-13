From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] patchutils: add version 0.3.4
Date: Sat, 13 Apr 2019 21:25:35 +0000
Message-ID: <59422.patch.81e9ddfd7217@nixpkgs.nixlore.dev>
In-Reply-To: <59422@nixpkgs.nixlore.dev>
References: <59422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59422/commits/81e9ddfd7217583b7af3335d7aa098309a946cce
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/patchutils/0.3.4.nix | 6 ++++++
 pkgs/top-level/all-packages.nix      | 2 ++
 2 files changed, 8 insertions(+)
 create mode 100644 pkgs/tools/text/patchutils/0.3.4.nix

diff --git a/pkgs/tools/text/patchutils/0.3.4.nix b/pkgs/tools/text/patchutils/0.3.4.nix
new file mode 100644
index 000000000000..eab0e98f95c7
--- /dev/null
+++ b/pkgs/tools/text/patchutils/0.3.4.nix
@@ -0,0 +1,6 @@
+{ callPackage, ... } @ args:
+
+callPackage ./generic.nix (args // rec {
+  version = "0.3.4";
+  sha256 = "0xp8mcfyi5nmb5a2zi5ibmyshxkb1zv1dgmnyn413m7ahgdx8mfg";
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 261283800d75..0291fccab145 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4883,6 +4883,8 @@ in
 
   patchutils = patchutils_0_3_3;
 
+  patchutils_0_3_4 = callPackage ../tools/text/patchutils/0.3.4.nix { };
+
   patchutils_0_3_3 = callPackage ../tools/text/patchutils/0.3.3.nix { };
 
   parted = callPackage ../tools/misc/parted { };
