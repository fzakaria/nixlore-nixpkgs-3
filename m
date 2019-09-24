From: =?utf-8?q?Kier=C3=A1n_Meinhardt?= <kieran.meinhardt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] idrisPackages.heyting-algebra: mark as broken
Date: Tue, 24 Sep 2019 15:06:46 +0000
Message-ID: <69358.patch.7df8575a723a@nixpkgs.nixlore.dev>
In-Reply-To: <69358@nixpkgs.nixlore.dev>
References: <69358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69358/commits/7df8575a723abaac022fa6bbd77aba66b96631f6
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The functionality provided by this package has been added to the Idris contrib library (module `Interfaces.Verified`).
Therefore identifiers cannot be disambiguated anymore.
---
 pkgs/development/idris-modules/heyting-algebra.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/idris-modules/heyting-algebra.nix b/pkgs/development/idris-modules/heyting-algebra.nix
index 3fa546466c8a..e6656545cbe9 100644
--- a/pkgs/development/idris-modules/heyting-algebra.nix
+++ b/pkgs/development/idris-modules/heyting-algebra.nix
@@ -22,4 +22,6 @@ build-idris-package  {
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.brainrape ];
   };
+
+  broken = true;
 }
