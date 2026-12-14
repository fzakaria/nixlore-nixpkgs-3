From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] zitadel: Drop nrabulinski as maintainer
Date: Mon, 14 Dec 2026 23:16:06 +0000
Message-ID: <602551.patch.67940fbacdf9@nixpkgs.nixlore.dev>
In-Reply-To: <602551@nixpkgs.nixlore.dev>
References: <602551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602551/commits/67940fbacdf9a46d66bfa67aa06488b9f31ee22f
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zi/zitadel/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/zi/zitadel/package.nix b/pkgs/by-name/zi/zitadel/package.nix
index 493e2a1e7e22..e39149d28dda 100644
--- a/pkgs/by-name/zi/zitadel/package.nix
+++ b/pkgs/by-name/zi/zitadel/package.nix
@@ -187,7 +187,10 @@ buildGoModule rec {
       lib.licenses.mit
     ];
     sourceProvenance = [ lib.sourceTypes.fromSource ];
-    maintainers = [ lib.maintainers.nrabulinski ];
+    maintainers = [ ];
+    knownVulnerabilities = [
+      "Zitadel has no active maintainer in nixpkgs and is not keeping up with the many reported vulnerabilities"
+    ];
     mainProgram = "zitadel";
   };
 }
