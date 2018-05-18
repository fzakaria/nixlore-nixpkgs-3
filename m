From: =?utf-8?q?Philippe_Gr=C3=A9goire?= <pg@pgregoire.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Remove all references to absent nixos-prepare-root
Date: Fri, 18 May 2018 13:54:32 +0000
Message-ID: <40723.patch.536a41171b70@nixpkgs.nixlore.dev>
In-Reply-To: <40723@nixpkgs.nixlore.dev>
References: <40723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40723/commits/536a41171b70dd3ef2c064d11705d11ee86f3269
X-GitHub-Login: antifob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the broken 0f5d5970b28c9d85e7166f85ecfa3f86064d3f25 commit.
---
 nixos/modules/installer/tools/tools.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
index beac9e29d59c..42b00b2025d8 100644
--- a/nixos/modules/installer/tools/tools.nix
+++ b/nixos/modules/installer/tools/tools.nix
@@ -76,7 +76,7 @@ in
       ];
 
     system.build = {
-      inherit nixos-install nixos-prepare-root nixos-generate-config nixos-option nixos-rebuild nixos-enter;
+      inherit nixos-install nixos-generate-config nixos-option nixos-rebuild nixos-enter;
     };
 
   };
