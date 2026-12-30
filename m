From: "ScribblerCoder" <silvercryptor@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cozypkg: enable structuredAttrs
Date: Wed, 30 Dec 2026 15:33:56 +0000
Message-ID: <609477.patch.8cf75e532d8c@nixpkgs.nixlore.dev>
In-Reply-To: <609477@nixpkgs.nixlore.dev>
References: <609477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609477/commits/8cf75e532d8ca0308c130974b38f2d769fcd03de
X-GitHub-Login: ScribblerCoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cozypkg/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/cozypkg/package.nix b/pkgs/by-name/co/cozypkg/package.nix
index e3d532f8cbaf..474b968d64cd 100644
--- a/pkgs/by-name/co/cozypkg/package.nix
+++ b/pkgs/by-name/co/cozypkg/package.nix
@@ -14,6 +14,8 @@ buildGoModule (finalAttrs: {
   pname = "cozypkg";
   version = "1.8.1";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "cozystack";
     repo = "cozystack";
