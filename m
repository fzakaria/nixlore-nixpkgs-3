From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.oxygen-icons: fix gtk-icon-cache failing
Date: Wed, 16 Dec 2026 20:33:20 +0000
Message-ID: <603397.patch.b6f83157ee6b@nixpkgs.nixlore.dev>
In-Reply-To: <603397@nixpkgs.nixlore.dev>
References: <603397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603397/commits/b6f83157ee6b97e9cf559f34fb06db5f41847b33
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: 6.33 is not getting backported
---
 pkgs/kde/frameworks/oxygen-icons/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/kde/frameworks/oxygen-icons/default.nix b/pkgs/kde/frameworks/oxygen-icons/default.nix
index 374365715a16..1f803c9243df 100644
--- a/pkgs/kde/frameworks/oxygen-icons/default.nix
+++ b/pkgs/kde/frameworks/oxygen-icons/default.nix
@@ -3,4 +3,10 @@ mkKdeDerivation {
   pname = "oxygen-icons";
 
   dontStrip = true;
+
+  # Delete broken copies of icons that make gtk-icon-cache fail
+  # This is fixed upstream in 6.33, but that will not be backported to NixOS 26.11
+  postInstall = ''
+    find $out -name "go-first copy.svg" -delete
+  '';
 }
