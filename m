From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] devpod: enable structuredAttrs
Date: Sun, 20 Dec 2026 23:58:33 +0000
Message-ID: <605266.patch.0cc611d105ef@nixpkgs.nixlore.dev>
In-Reply-To: <605266@nixpkgs.nixlore.dev>
References: <605266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605266/commits/0cc611d105ef64d2a35aa93ea1d42a2f3818be35
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/devpod/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/devpod/default.nix b/pkgs/development/tools/devpod/default.nix
index 4f80ecb18eb0..6502eef88d06 100644
--- a/pkgs/development/tools/devpod/default.nix
+++ b/pkgs/development/tools/devpod/default.nix
@@ -47,6 +47,8 @@ let
     pname = "devpod";
     inherit version src meta;
 
+    __structuredAttrs = true;
+
     vendorHash = null;
 
     env.CGO_ENABLED = 0;
