From: "Travis A. Everett" <travis.a.everett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/24] move makeWrapper to nativeBuildInputs
Date: Thu, 23 Apr 2020 00:09:20 +0000
Message-ID: <85827.patch.714c0b924df0@nixpkgs.nixlore.dev>
In-Reply-To: <85827@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827/commits/714c0b924df0fb1439d933df939e242b82e0f951
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/resholve/deps.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/misc/resholve/deps.nix b/pkgs/development/misc/resholve/deps.nix
index 94bcdcb5827e..9be283e49335 100644
--- a/pkgs/development/misc/resholve/deps.nix
+++ b/pkgs/development/misc/resholve/deps.nix
@@ -87,9 +87,9 @@ rec {
     # passing in from resholve.nix
     patches = oilPatches;
 
-    buildInputs = [ readline cmark py-yajl makeWrapper ];
+    buildInputs = [ readline cmark py-yajl ];
 
-    nativeBuildInputs = [ re2c file ];
+    nativeBuildInputs = [ re2c file makeWrapper ];
 
     propagatedBuildInputs = with python27Packages; [ six typing ];
 
