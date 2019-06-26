From: "Daniel Schaefer" <git@danielschaefer.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome3.gnome-user-docs: Add meta attributes
Date: Wed, 26 Jun 2019 19:49:05 +0000
Message-ID: <63825.patch.da4aac76cfb7@nixpkgs.nixlore.dev>
In-Reply-To: <63825@nixpkgs.nixlore.dev>
References: <63825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63825/commits/da4aac76cfb73fc0feefa876f83ad6d65cde2ee7
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/documentation/gnome-user-docs/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/data/documentation/gnome-user-docs/default.nix b/pkgs/data/documentation/gnome-user-docs/default.nix
index f87fc1535554..4bdfa70c63ff 100644
--- a/pkgs/data/documentation/gnome-user-docs/default.nix
+++ b/pkgs/data/documentation/gnome-user-docs/default.nix
@@ -17,4 +17,11 @@ stdenv.mkDerivation rec {
       attrPath = "gnome3.gnome-user-docs";
     };
   };
+
+  meta = {
+    homepage = "https://gitlab.gnome.org/GNOME/gnome-user-docs";
+    description = "GNOME User Documentation";
+    license = stdenv.lib.licenses.cc-by-30;
+    maintainers = gnome3.maintainers;
+  };
 }
