From: "Thomas Mader" <thomas.mader@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dub: Fix package build
Date: Mon, 14 Jan 2019 12:57:13 +0000
Message-ID: <53940.patch.4b08662e74ba@nixpkgs.nixlore.dev>
In-Reply-To: <53940@nixpkgs.nixlore.dev>
References: <53940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53940/commits/4b08662e74ba2df15e99156d7b52ed36e163a5e0
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/dub/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/tools/build-managers/dub/default.nix b/pkgs/development/tools/build-managers/dub/default.nix
index 11461fc69522..acb8f96b2c4f 100644
--- a/pkgs/development/tools/build-managers/dub/default.nix
+++ b/pkgs/development/tools/build-managers/dub/default.nix
@@ -24,6 +24,15 @@ let
     postPatch = ''
         substituteInPlace test/fetchzip.sh \
             --replace "dub remove" "\"${dubvar}\" remove"
+
+        substituteInPlace test/interactive-remove.sh \
+            --replace "0.9.20" "1.9.0"
+
+        substituteInPlace test/interactive-remove.sh \
+            --replace "0.9.21" "1.10.0"
+
+        substituteInPlace test/interactive-remove.sh \
+            --replace "select.*0\.9\.20.*0\.9\.21.*" "select.*1\.9\.0.*1\.10\.0.*"
     '';
 
     nativeBuildInputs = [ dmd libevent rsync ];
