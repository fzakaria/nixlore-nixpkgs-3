From: "Alva" <alva@skogen.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oil: add passthru.shellPath
Date: Sun, 06 Oct 2019 15:20:48 +0000
Message-ID: <70531.patch.fe30f418900c@nixpkgs.nixlore.dev>
In-Reply-To: <70531@nixpkgs.nixlore.dev>
References: <70531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70531/commits/fe30f418900c631c2774dd4310e835cdda062050
X-GitHub-Login: illfygli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/oil/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/shells/oil/default.nix b/pkgs/shells/oil/default.nix
index 656a84a52777..c88e012a0c37 100644
--- a/pkgs/shells/oil/default.nix
+++ b/pkgs/shells/oil/default.nix
@@ -43,4 +43,8 @@ stdenv.mkDerivation rec {
 
     maintainers = with lib.maintainers; [ lheckemann ];
   };
+
+  passthru = {
+      shellPath = "/bin/osh";
+  };
 }
