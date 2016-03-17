From: "Mathieu Boespflug" <m@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform: allow compiling with go-1.6 and above, not just go-1.6.
Date: Thu, 17 Mar 2016 15:28:37 +0000
Message-ID: <13994.patch.24c963689810@nixpkgs.nixlore.dev>
In-Reply-To: <13994@nixpkgs.nixlore.dev>
References: <13994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13994/commits/24c96368981060001a6eb88832977ccc7f4d9680
X-GitHub-Login: mboes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/go-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index 03c54d2ccc66..d1a65a8a1525 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -3465,7 +3465,7 @@ let
     rev = "v0.6.13";
     owner = "hashicorp";
     repo = "terraform";
-    disabled = !isGo16;
+    disabled = isGo14 || isGo15;
     sha256 = "1f1xm5pyz1hxqm2k74psanirpydf71pmxixplyc2x2w68hgjzi2l";
 
     buildInputs = [ ];
