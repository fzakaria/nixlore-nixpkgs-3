From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] calligra2: broken due to freetds upgrade but we already have calligra 3
Date: Sat, 04 Nov 2017 03:14:40 +0000
Message-ID: <31224.patch.2902e8c5ca38@nixpkgs.nixlore.dev>
In-Reply-To: <31224@nixpkgs.nixlore.dev>
References: <31224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31224/commits/2902e8c5ca3869cf5fe72af7644c76f0d6bab5d9
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/calligra/2.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/office/calligra/2.nix b/pkgs/applications/office/calligra/2.nix
index 76027f29a707..959a44a35c10 100644
--- a/pkgs/applications/office/calligra/2.nix
+++ b/pkgs/applications/office/calligra/2.nix
@@ -51,5 +51,6 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ phreedom ebzzry ];
     inherit (kdelibs4.meta) platforms;
     license = licenses.gpl2;
+    broken = true;
   };
 }
