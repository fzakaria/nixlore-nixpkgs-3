From: "Benjamin Mellor" <ben@smokingkangaroo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] syncthing-gtk: explicitly depend on gobjectIntrospection
Date: Fri, 26 Jan 2018 01:55:53 +0000
Message-ID: <34277.patch.cdb42d650abc@nixpkgs.nixlore.dev>
In-Reply-To: <34277@nixpkgs.nixlore.dev>
References: <34277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34277/commits/cdb42d650abcca5643ad938a07b2cdf754255b3f
X-GitHub-Login: cumber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously atk had gobjectIntrospection as a propagated build input,
which was making its way into librsvg (even without enableIntrospection
set to true) and then to syncthing-gtk.
---
 pkgs/top-level/python-packages.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e45418fba46d..4919b2cd7a2f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17343,7 +17343,8 @@ in {
 
     propagatedBuildInputs = with self; [ pkgs.syncthing dateutil pyinotify
       pkgs.libnotify
-      (pkgs.librsvg.override { withGTK = true; })
+      (pkgs.librsvg.override { enableIntrospection = true; })
+      pkgs.gobjectIntrospection
       pkgs.psmisc pygobject3 pkgs.gtk3
     ];
 
