From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autobrr: run web checks
Date: Tue, 22 Dec 2026 19:12:34 +0000
Message-ID: <606071.patch.39f9e4cf12b3@nixpkgs.nixlore.dev>
In-Reply-To: <606071@nixpkgs.nixlore.dev>
References: <606071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606071/commits/39f9e4cf12b344476ef8267ba6685700f3354f2e
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autobrr/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/au/autobrr/package.nix b/pkgs/by-name/au/autobrr/package.nix
index b418dd5609e9..4b333d9269f7 100644
--- a/pkgs/by-name/au/autobrr/package.nix
+++ b/pkgs/by-name/au/autobrr/package.nix
@@ -88,6 +88,13 @@ buildGoModule (finalAttrs: {
         cp -r dist "$out"
         runHook postInstall
       '';
+
+      doCheck = true;
+      checkPhase = ''
+        runHook preCheck
+        pnpm test
+        runHook postCheck
+      '';
     });
   };
 
