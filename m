From: "Ingo Blechschmidt" <iblech@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] tikzit: remove now-superfluous HTTPS fix
Date: Mon, 15 Oct 2018 18:50:03 +0000
Message-ID: <48479.patch.04169b570134@nixpkgs.nixlore.dev>
In-Reply-To: <48479@nixpkgs.nixlore.dev>
References: <48479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48479/commits/04169b570134bbae43b2f11f9b1be83c2eb22a68
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tikzit/default.nix | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/tools/typesetting/tikzit/default.nix b/pkgs/tools/typesetting/tikzit/default.nix
index a03bf0ff81e9..94e62f3e8353 100644
--- a/pkgs/tools/typesetting/tikzit/default.nix
+++ b/pkgs/tools/typesetting/tikzit/default.nix
@@ -7,21 +7,10 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "tikzit";
     repo = "tikzit";
-    rev = "fcc77f8b47882a77a9fced1e131fc6db092db749";
-    sha256 = "0xlk7k464s0f06bnkdj7jzdrhmxxsr0304zi7rgl6x5mgs022jk1";
+    rev = "d005c0ab40b98a5d91a85e288715d948d25c2274";
+    sha256 = "1qbh1y9fgh947h27gifl3lz391sajdimaqadrf52m42b855b8qx3";
   };
 
-  # TikZiT checks for updates by fetching a certain HTTP URL.
-  # The security impact of not fetching over HTTPS is minimal, since TikZiT
-  # uses the response only to display an information box, but it's probably
-  # still better to follow best practices and fetch over HTTPS.
-  #
-  # This fix is not yet contained in upstream because of difficulties with Qt
-  # and SSL on Ubuntu, see https://github.com/tikzit/tikzit/pull/34.
-  preBuild = ''
-    sed -ie 's+http://tikzit.github.io/+https://tikzit.github.io/+' src/tikzit.cpp
-  '';
-
   nativeBuildInputs = [ qmake qttools flex bison ];
   buildInputs = [ qtbase ];
 
