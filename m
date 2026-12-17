From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xmessage: enable structuredAttrs
Date: Thu, 17 Dec 2026 18:10:23 +0000
Message-ID: <603870.patch.ce1bf943a3a2@nixpkgs.nixlore.dev>
In-Reply-To: <603870@nixpkgs.nixlore.dev>
References: <603870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603870/commits/ce1bf943a3a27561f1395701cb0ffdb0ae1f71b4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmessage/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/xm/xmessage/package.nix b/pkgs/by-name/xm/xmessage/package.nix
index 76bb66937226..7e99f5de31c8 100644
--- a/pkgs/by-name/xm/xmessage/package.nix
+++ b/pkgs/by-name/xm/xmessage/package.nix
@@ -42,6 +42,8 @@ stdenv.mkDerivation (finalAttrs: {
     '';
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Display a message or query in a window";
     longDescription = ''
