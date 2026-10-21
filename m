From: "myul" <hdx0729@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dashbeam-cli: enable structured attributes
Date: Wed, 21 Oct 2026 09:43:20 +0000
Message-ID: <576756.patch.4d6402656929@nixpkgs.nixlore.dev>
In-Reply-To: <576756@nixpkgs.nixlore.dev>
References: <576756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576756/commits/4d6402656929fe0832e89c1b749c88fd5adec70f
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dashbeam/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/da/dashbeam/package.nix b/pkgs/by-name/da/dashbeam/package.nix
index bee26e97ca56..9b2260b19f5f 100644
--- a/pkgs/by-name/da/dashbeam/package.nix
+++ b/pkgs/by-name/da/dashbeam/package.nix
@@ -54,6 +54,8 @@ let
     pname = "dashbeam-cli";
     inherit version src;
 
+    __structuredAttrs = true;
+
     cargoRoot = "engine";
     buildAndTestSubdir = "engine";
     cargoBuildFlags = [
