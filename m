From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] stardict: 3.0.3 is broken by upstream deleting 3.0.3
Date: Mon, 14 Mar 2016 14:32:07 +0000
Message-ID: <13919.patch.ddbb28844dcf@nixpkgs.nixlore.dev>
In-Reply-To: <13919@nixpkgs.nixlore.dev>
References: <13919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13919/commits/ddbb28844dcf5189db3ee51ad914c0ecd9256e78
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/stardict/stardict.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/stardict/stardict.nix b/pkgs/applications/misc/stardict/stardict.nix
index 600642f488ac..16ca7957c12c 100644
--- a/pkgs/applications/misc/stardict/stardict.nix
+++ b/pkgs/applications/misc/stardict/stardict.nix
@@ -40,5 +40,6 @@ stdenv.mkDerivation rec {
     description = "An international dictionary supporting fuzzy and glob style matching";
     license = stdenv.lib.licenses.lgpl3;
     maintainers = with stdenv.lib.maintainers; [qknight];
+    broken = true;
   };
 }
