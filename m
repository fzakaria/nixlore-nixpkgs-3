From: "Wei-Ming Yang" <rick68@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ostinato: fix a incorrect section which ostinato be placed from TOOLS to APPLICATIONS in all-packages.nix
Date: Sun, 03 Jan 2016 08:14:10 +0000
Message-ID: <12103.patch.7ad018b786f2@nixpkgs.nixlore.dev>
In-Reply-To: <12103@nixpkgs.nixlore.dev>
References: <12103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12103/commits/7ad018b786f24848575ab94fcc8b30380f8e9cb4
X-GitHub-Login: rick68
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3a5a4fd4e8d4..bc3a031127ad 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2596,8 +2596,6 @@ let
 
   ossec = callPackage ../tools/security/ossec {};
 
-  ostinato = callPackage ../applications/networking/ostinato { };
-
   ostree = callPackage ../tools/misc/ostree { };
 
   otpw = callPackage ../os-specific/linux/otpw { };
@@ -12611,6 +12609,8 @@ let
 
   oroborus = callPackage ../applications/window-managers/oroborus {};
 
+  ostinato = callPackage ../applications/networking/ostinato { };
+
   panamax_api = callPackage ../applications/networking/cluster/panamax/api {
     ruby = ruby_2_1;
   };
