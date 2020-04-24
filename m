From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] nheko: fix boost make issue
Date: Fri, 24 Apr 2020 08:16:00 +0000
Message-ID: <85922.patch.648712b7bfbf@nixpkgs.nixlore.dev>
In-Reply-To: <85922@nixpkgs.nixlore.dev>
References: <85922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85922/commits/648712b7bfbf0c607515e32840b439e28ac177c6
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/nheko/default.nix          | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/nheko/default.nix b/pkgs/applications/networking/instant-messengers/nheko/default.nix
index 67b8cd6fa419..0de96c10d597 100644
--- a/pkgs/applications/networking/instant-messengers/nheko/default.nix
+++ b/pkgs/applications/networking/instant-messengers/nheko/default.nix
@@ -53,6 +53,11 @@ mkDerivation rec {
     cmake
     pkgconfig
   ];
+  cmakeFlags = [
+    # Can be removed once either https://github.com/NixOS/nixpkgs/pull/85254 or
+    # https://github.com/NixOS/nixpkgs/pull/73940 are merged
+    "-DBoost_NO_BOOST_CMAKE=TRUE"
+  ];
 
   buildInputs = [
     nlohmann_json
