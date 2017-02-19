From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/50] kde4: Don't use callPackage on something that isn't a package
Date: Sun, 19 Feb 2017 00:47:18 +0000
Message-ID: <22977.patch.fbf12d9f702b@nixpkgs.nixlore.dev>
In-Reply-To: <22977@nixpkgs.nixlore.dev>
References: <22977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22977/commits/fbf12d9f702bc3d994af9de8eb4ded99e55ea75e
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d1eb612123a6..78d71cc3dfaa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16705,9 +16705,10 @@ with pkgs;
       });
 
       self = lib.makeScope deps.newScope (self: with self;
-        deps.callPackage ../desktops/kde-4.14 {
+        import ../desktops/kde-4.14 {
           callPackageOrig = pkgs.callPackage;
           inherit (self) callPackage;
+          inherit stdenv qt48 kdelibs;
         }
       );
     in recurseIntoAttrs self;
