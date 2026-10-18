From: "Loong" <git@loongw.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] maa-assistant-arknights: document FastDeploy revision sources
Date: Sun, 18 Oct 2026 21:40:21 +0000
Message-ID: <575756.patch.22cd0f7ad77b@nixpkgs.nixlore.dev>
In-Reply-To: <575756@nixpkgs.nixlore.dev>
References: <575756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575756/commits/22cd0f7ad77bd40bb42016313b3ee730cb8bc4d2
X-GitHub-Login: wangl-cc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261018214021.C2ARubk1TrjjP0op3ef0uorgPf8nqRichaudy-3L2wM@z>

---
 pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix b/pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix
index 801fbfde26dd..090f846200b2 100644
--- a/pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix
+++ b/pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix
@@ -21,7 +21,10 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "MaaXYZ";
     repo = "FastDeploy";
-    # Match MaaDeps v2.14.1, used by MAA 6.20.0.
+    # MAA pins its MaaDeps release here:
+    # https://github.com/MaaAssistantArknights/MaaAssistantArknights/blob/v6.20.0/tools/maadeps-download.py#L13
+    # Match the FastDeploy REF from that MaaDeps release:
+    # https://github.com/MaaAssistantArknights/MaaDeps/blob/v2.14.1/vcpkg-overlay/ports/maa-fastdeploy/portfile.cmake#L4
     rev = "e962983da6daba7d0c12f6bf5f8ff7173be70982";
     hash = "sha256-T20WhXE1toEgeXbMlQn9EnLXoz5vepUca4p7C2tQK44=";
   };
