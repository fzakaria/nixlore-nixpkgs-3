From: "h" <h@h.wer.ee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goreleaser: fix reproducibility
Date: Thu, 10 Dec 2026 09:37:52 +0000
Message-ID: <600256.patch.fd8c23ce0e9e@nixpkgs.nixlore.dev>
In-Reply-To: <600256@nixpkgs.nixlore.dev>
References: <600256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600256/commits/fd8c23ce0e9e8bd5eac9d41814a5dd534f919033
X-GitHub-Login: hello-smile6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goreleaser/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/goreleaser/package.nix b/pkgs/by-name/go/goreleaser/package.nix
index 6ef200cdb9ff..243bf6cb2a47 100644
--- a/pkgs/by-name/go/goreleaser/package.nix
+++ b/pkgs/by-name/go/goreleaser/package.nix
@@ -22,7 +22,14 @@ buildGo127Module (finalAttrs: {
     hash = "sha256-3TVXhlR0TOHo1KjT4Z+ZgWdE8ozufK0JHLY3I7Kjz9Y=";
   };
 
-  vendorHash = "sha256-0Acpqiuf2ZoylpZrcv1qglyGfXX1HYBOnjv7wF89i8w=";
+  vendorHash = "sha256-rN8lZLihyjDQkfgtaZrQzYBvGGs8KcHsJEmMxW4hDd0=";
+
+  overrideModAttrs = {
+    postBuild = ''
+      substituteInPlace vendor/github.com/muesli/mango/mango.go \
+        --replace-fail "time.Now()" "time.Date(1970, 1, 1, 0, 0, 0, 0, time.UTC)"
+    '';
+  };
 
   ldflags = [
     "-s"
