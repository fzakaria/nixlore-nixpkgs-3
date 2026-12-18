From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubernetes-metrics-server: 0.9.1 -> 0.9.2
Date: Fri, 18 Dec 2026 20:21:41 +0000
Message-ID: <604384.patch.9f2fa9881603@nixpkgs.nixlore.dev>
In-Reply-To: <604384@nixpkgs.nixlore.dev>
References: <604384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604384/commits/9f2fa9881603894152d5864adffadf5f63c3ef64
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubernetes-metrics-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kubernetes-metrics-server/package.nix b/pkgs/by-name/ku/kubernetes-metrics-server/package.nix
index 511b6703b957..72249172051d 100644
--- a/pkgs/by-name/ku/kubernetes-metrics-server/package.nix
+++ b/pkgs/by-name/ku/kubernetes-metrics-server/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "kubernetes-metrics-server";
-  version = "0.9.1";
+  version = "0.9.2";
 
   src = fetchFromGitHub {
     owner = "kubernetes-sigs";
     repo = "metrics-server";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-1yzX1GkuCA321Z+v4XQqzO6Leuy5DhUUU0l8wlYJ16Y=";
+    sha256 = "sha256-Vt2xCffh05PsBxM/JIXO9U/MSiEvUgdfmzWJfvewbTU=";
   };
 
-  vendorHash = "sha256-r1E2ZxLLVcZEZd8iih3SJhkjfUeN48NWuZbxgwxCpYE=";
+  vendorHash = "sha256-PK0+7XKrUVmIaFfPnZvJWWzy/XMvJbKcA8yKpqDyQBM=";
 
   preCheck = ''
     # the e2e test breaks the sandbox, so let's skip that
