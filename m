From: "Ingo Blechschmidt" <iblech@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] tikzit: ensure updates are checked over HTTPS
Date: Mon, 15 Oct 2018 18:50:02 +0000
Message-ID: <48479.patch.8351da150dee@nixpkgs.nixlore.dev>
In-Reply-To: <48479@nixpkgs.nixlore.dev>
References: <48479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48479/commits/8351da150dee6099df49564999d265f81821cec4
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tikzit/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/tools/typesetting/tikzit/default.nix b/pkgs/tools/typesetting/tikzit/default.nix
index 34c40acbd590..a03bf0ff81e9 100644
--- a/pkgs/tools/typesetting/tikzit/default.nix
+++ b/pkgs/tools/typesetting/tikzit/default.nix
@@ -11,6 +11,17 @@ stdenv.mkDerivation rec {
     sha256 = "0xlk7k464s0f06bnkdj7jzdrhmxxsr0304zi7rgl6x5mgs022jk1";
   };
 
+  # TikZiT checks for updates by fetching a certain HTTP URL.
+  # The security impact of not fetching over HTTPS is minimal, since TikZiT
+  # uses the response only to display an information box, but it's probably
+  # still better to follow best practices and fetch over HTTPS.
+  #
+  # This fix is not yet contained in upstream because of difficulties with Qt
+  # and SSL on Ubuntu, see https://github.com/tikzit/tikzit/pull/34.
+  preBuild = ''
+    sed -ie 's+http://tikzit.github.io/+https://tikzit.github.io/+' src/tikzit.cpp
+  '';
+
   nativeBuildInputs = [ qmake qttools flex bison ];
   buildInputs = [ qtbase ];
 
