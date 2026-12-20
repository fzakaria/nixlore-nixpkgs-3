From: "Muhammad Talal Anwar" <noreply@talal.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ia-writer-duospace: 0-unstable-2018-07-21 -> 0-unstable-2023-06-16
Date: Sun, 20 Dec 2026 21:12:40 +0000
Message-ID: <605214.patch.add70569e98e@nixpkgs.nixlore.dev>
In-Reply-To: <605214@nixpkgs.nixlore.dev>
References: <605214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605214/commits/add70569e98eca1418a5913ae651a83d4e9ba3b2
X-GitHub-Login: talal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ia/ia-writer-duospace/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ia/ia-writer-duospace/package.nix b/pkgs/by-name/ia/ia-writer-duospace/package.nix
index 422f2bbb036e..6ef45f8a05c2 100644
--- a/pkgs/by-name/ia/ia-writer-duospace/package.nix
+++ b/pkgs/by-name/ia/ia-writer-duospace/package.nix
@@ -6,20 +6,20 @@
 
 stdenvNoCC.mkDerivation {
   pname = "ia-writer-duospace";
-  version = "0-unstable-2018-07-21";
+  version = "0-unstable-2023-06-16";
 
   src = fetchFromGitHub {
     owner = "iaolo";
     repo = "iA-Fonts";
-    rev = "55edf60f544078ab1e14987bc67e9029a200e0eb";
-    hash = "sha256-/ifzOScILLuFkjFIgpy0ArCcelgealbpypKvZ46xApU=";
+    rev = "f32c04c3058a75d7ce28919ce70fe8800817491b";
+    hash = "sha256-2T165nFfCzO65/PIHauJA//S+zug5nUwPcg8NUEydfc=";
   };
 
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/share/fonts/opentype
-    cp "iA Writer Duospace/OTF (Mac)/"*.otf $out/share/fonts/opentype/
+    install -Dm644 "iA Writer Duo/Static/"*.ttf -t $out/share/fonts/truetype
+    install -Dm644 "iA Writer Duo/Variable/"*.ttf -t $out/share/fonts/truetype
 
     runHook postInstall
   '';
