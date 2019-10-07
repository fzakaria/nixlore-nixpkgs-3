From: "Alva" <alva@skogen.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] oil: add passthru.shellPath
Date: Mon, 07 Oct 2019 11:13:34 +0000
Message-ID: <70609.patch.ab15c673fdde@nixpkgs.nixlore.dev>
In-Reply-To: <70609@nixpkgs.nixlore.dev>
References: <70609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70609/commits/ab15c673fddef8df78eb7da335be9de72ca8d628
X-GitHub-Login: Thesola10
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
