From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] elementary-planner: change pname to match attribute/etc
Date: Thu, 30 Jan 2020 14:23:44 +0000
Message-ID: <78859.patch.a0a31f072aef@nixpkgs.nixlore.dev>
In-Reply-To: <78859@nixpkgs.nixlore.dev>
References: <78859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78859/commits/a0a31f072aef8b525d036af3208f8a375f9632ee
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream doesn't use the name "elementary-planner",
but rename in our packaging and be consistent about it
to avoid confusion with gnome's planner.
---
 pkgs/applications/office/elementary-planner/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/elementary-planner/default.nix b/pkgs/applications/office/elementary-planner/default.nix
index c9f7679eccd5..ac269ab4d6d7 100644
--- a/pkgs/applications/office/elementary-planner/default.nix
+++ b/pkgs/applications/office/elementary-planner/default.nix
@@ -14,11 +14,11 @@
 }:
 
 stdenv.mkDerivation rec {
-  pname = "planner";
+  pname = "elementary-planner";
   version = "2.1.1";
   src = fetchFromGitHub {
     owner = "alainm23";
-    repo = pname;
+    repo = "planner";
     rev = version;
     sha256 = "0swj94pqf00wwzsgjap8z19k33gg1wj2b78ba1aj9h791j8lmaim";
   };
