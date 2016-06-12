From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] pash: add shellPath passthru
Date: Sun, 12 Jun 2016 19:39:39 +0000
Message-ID: <16189.patch.27ef2eb695c7@nixpkgs.nixlore.dev>
In-Reply-To: <16189@nixpkgs.nixlore.dev>
References: <16189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16189/commits/27ef2eb695c712a0b6e054f789c4f27f915b9055
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/pash/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/shells/pash/default.nix b/pkgs/shells/pash/default.nix
index b9a8397e3ba1..0b424c897771 100644
--- a/pkgs/shells/pash/default.nix
+++ b/pkgs/shells/pash/default.nix
@@ -22,4 +22,8 @@ buildDotnetPackage rec {
     platforms = platforms.all;
     license = with licenses; [ bsd3 gpl3 ];
   };
+
+  passthru = {
+    shellPath = "/bin/pash";
+  };
 }
