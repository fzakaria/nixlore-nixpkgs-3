From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tablist: init at 0.70
Date: Mon, 23 Nov 2015 09:55:30 +0000
Message-ID: <11220.patch.ce79dd4f2514@nixpkgs.nixlore.dev>
In-Reply-To: <11220@nixpkgs.nixlore.dev>
References: <11220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11220/commits/ce79dd4f2514e55cb6dd658b25d27a3331b6922d
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index a92f0d66ad1a..35e0bf5ca8c3 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -83,6 +83,16 @@ let self = _self // overrides;
     };
   };
 
+  tablist = melpaBuild rec {
+    pname = "tablist";
+    inherit (pdf-tools) src version;
+    fileSpecs = [ "lisp/tablist.el" "lisp/tablist-filter.el" ];
+    meta = {
+      description = "Extended tabulated-list-mode";
+      license = gpl3;
+    };
+  };
+
   ag = melpaBuild rec {
     pname   = "ag";
     version = "0.44";
