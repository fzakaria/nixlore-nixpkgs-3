From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] devpod-desktop: enable structuredAttrs
Date: Sun, 20 Dec 2026 23:58:34 +0000
Message-ID: <605266.patch.4e69c80cd0e0@nixpkgs.nixlore.dev>
In-Reply-To: <605266@nixpkgs.nixlore.dev>
References: <605266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605266/commits/4e69c80cd0e00e7cdb0f8bee1ce9195ecb26eb60
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/devpod/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/devpod/default.nix b/pkgs/development/tools/devpod/default.nix
index 6502eef88d06..5836ab111403 100644
--- a/pkgs/development/tools/devpod/default.nix
+++ b/pkgs/development/tools/devpod/default.nix
@@ -79,6 +79,8 @@ let
     pname = "devpod-desktop";
     inherit version src;
 
+    __structuredAttrs = true;
+
     sourceRoot = "${src.name}/desktop";
 
     offlineCache = fetchYarnDeps {
