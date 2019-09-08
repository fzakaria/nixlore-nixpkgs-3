From: "Simon Chatterjee" <code@chatts.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pythonPackages.uvicorn: fix propagated LICENSE.md
Date: Sun, 08 Sep 2019 19:27:23 +0000
Message-ID: <68321.patch.a3e33b69bac8@nixpkgs.nixlore.dev>
In-Reply-To: <68321@nixpkgs.nixlore.dev>
References: <68321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68321/commits/a3e33b69bac863837e63dfeac5fcd25f34c47ef1
X-GitHub-Login: simonchatts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uvicorn/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/uvicorn/default.nix b/pkgs/development/python-modules/uvicorn/default.nix
index 9f7efef1e843..a525846be767 100644
--- a/pkgs/development/python-modules/uvicorn/default.nix
+++ b/pkgs/development/python-modules/uvicorn/default.nix
@@ -43,6 +43,12 @@ buildPythonPackage rec {
     pytest
   '';
 
+  # LICENCE.md gets propagated without this, causing collisions
+  # see https://github.com/encode/uvicorn/issues/392
+  postInstall = ''
+    rm $out/LICENSE.md
+  '';
+
   meta = with lib; {
     homepage = https://www.uvicorn.org/;
     description = "The lightning-fast ASGI server";
