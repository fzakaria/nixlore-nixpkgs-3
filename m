From: "Leo Colisson" <leo.colisson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] imapnotify: inherit inside all-packages
Date: Fri, 22 Jun 2018 18:38:05 +0000
Message-ID: <42389.patch.4509fdba3f78@nixpkgs.nixlore.dev>
In-Reply-To: <42389@nixpkgs.nixlore.dev>
References: <42389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42389/commits/4509fdba3f786818a2e3b9bc848d84a33f5b0ab3
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6ea10e35b8d0..866e1cfbd4a3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16559,7 +16559,7 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) ApplicationServices;
   });
 
-  imapnotify = nodePackages.imapnotify;
+  inherit (nodePackages) imapnotify;
   
   # Impressive, formerly known as "KeyJNote".
   impressive = callPackage ../applications/office/impressive { };
