From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] openssh: enable structuredAttrs
Date: Tue, 29 Dec 2026 21:04:45 +0000
Message-ID: <609116.patch.0f3f388e7942@nixpkgs.nixlore.dev>
In-Reply-To: <609116@nixpkgs.nixlore.dev>
References: <609116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609116/commits/0f3f388e794201500229e8d4f1bb07f5f3ca5880
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4ddea98e38cbfab7f075b62f4a0c7f871366c6f3)
---
 pkgs/tools/networking/openssh/common.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index d439dba5f2b0..10a4820140f7 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -285,6 +285,8 @@ stdenv.mkDerivation (finalAttrs: {
       };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Implementation of the SSH protocol${extraDesc}";
     homepage = "https://www.openssh.com/";
