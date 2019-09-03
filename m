From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/81] fixup 70def03ea0491fa08f18c997b7fa9326b7fd07d5
Date: Tue, 03 Sep 2019 17:42:44 +0000
Message-ID: <68020.patch.7cfb2a56d193@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/7cfb2a56d19300b86778b0b9a58dfa88b935fa69
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/nix-doc-tools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/nix-doc-tools/default.nix b/pkgs/tools/misc/nix-doc-tools/default.nix
index 5c9a6eb7afd5..d666ed9334da 100644
--- a/pkgs/tools/misc/nix-doc-tools/default.nix
+++ b/pkgs/tools/misc/nix-doc-tools/default.nix
@@ -71,7 +71,7 @@ let
 
     set -eux
 
-	  find ${toString src} '*.xml' -type f -print0  \
+	  find "${toString src}" -name '*.xml' -type f -print0  \
       | xargs -0 -I{} -n1 \
         xmlformat --config-file '${./xmlformat.conf}' -i {}
    '';
