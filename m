From: "h" <h@h.wer.ee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goreleaser: fix reproducibility
Date: Thu, 10 Dec 2026 09:37:52 +0000
Message-ID: <600256.patch.cdbf3e0131fd@nixpkgs.nixlore.dev>
In-Reply-To: <600256@nixpkgs.nixlore.dev>
References: <600256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600256/commits/cdbf3e0131fd99a9a6f7a740117f4db8584aef85
X-GitHub-Login: hello-smile6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goreleaser/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/goreleaser/package.nix b/pkgs/by-name/go/goreleaser/package.nix
index acd4492abb02..2c0a8750c0e9 100644
--- a/pkgs/by-name/go/goreleaser/package.nix
+++ b/pkgs/by-name/go/goreleaser/package.nix
@@ -22,7 +22,14 @@ buildGo127Module (finalAttrs: {
     hash = "sha256-lSLSQ9VRhpldDoY5h6AuIjvlyv/xPF7JVrV+8bZT1j8=";
   };
 
-  vendorHash = "sha256-DrFVqBhPTJd49r+WzTr4L0LrJk2klzz/1s7dfQhoeF8=";
+  vendorHash = "sha256-tCGJ8p/z5IXW7r/OiuPpY2gxdi5oYuYpoot9PBzWBiY=";
+
+  overrideModAttrs = {
+    postBuild = ''
+      substituteInPlace vendor/github.com/muesli/mango/mango.go \
+        --replace-fail "time.Now()" "time.Date(1970, 1, 1, 0, 0, 0, 0, time.UTC)"
+    '';
+  };
 
   ldflags = [
     "-s"
