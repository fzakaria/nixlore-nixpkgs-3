From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] openssh_gssapi: 10.6p2 -> 10.7p2
Date: Wed, 30 Dec 2026 06:41:56 +0000
Message-ID: <609315.patch.60da882536de@nixpkgs.nixlore.dev>
In-Reply-To: <609315@nixpkgs.nixlore.dev>
References: <609315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609315/commits/60da882536de83970a29d1e79d08d9bfa6b489c9
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
(cherry picked from commit 528a90c3243df79a6a1ba243789f790046690309)
---
 pkgs/by-name/op/openssh/gssapi.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/op/openssh/gssapi.nix b/pkgs/by-name/op/openssh/gssapi.nix
index 2a1736022141..63292adccb69 100644
--- a/pkgs/by-name/op/openssh/gssapi.nix
+++ b/pkgs/by-name/op/openssh/gssapi.nix
@@ -1,14 +1,14 @@
 import ./generic.nix {
   pname = "openssh-with-gssapi";
-  version = "10.6p2";
-  hash = "sha256-muRIcgkM8vBrPPn/FH5/FvMJZxNAdj7S+ZJIOYrinVs=";
+  version = "10.7p2";
+  hash = "sha256-FvkQB64LlzC6+qLV8uzwheA+gV0sQoPDJbS/uyDRJGA=";
   extraDesc = " with GSSAPI support";
 
   extraPatches = fetchpatch: [
     (fetchpatch {
       name = "gssapi.patch";
-      url = "https://salsa.debian.org/ssh-team/openssh-gssapi/raw/debian/1%2510.6p1-1/debian/patches/gssapi.patch";
-      hash = "sha256-/gxGxXHyXo4xJXdoZiGSvKfej3Uws1vuzZUZXgZ2UwY=";
+      url = "https://salsa.debian.org/ssh-team/openssh-gssapi/raw/debian/1%2510.7p2-1/debian/patches/gssapi.patch";
+      hash = "sha256-WdXBUczGGSmM2fmr72+2wUtOEB2/1PpSbORoCzMxzvY=";
     })
   ];
 }
