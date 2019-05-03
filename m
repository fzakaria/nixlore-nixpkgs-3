From: "Michael Fellinger" <michael.fellinger@xing.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gem-config: add vpim
Date: Fri, 03 May 2019 16:50:33 +0000
Message-ID: <60874.patch.07b43d5877ca@nixpkgs.nixlore.dev>
In-Reply-To: <60874@nixpkgs.nixlore.dev>
References: <60874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60874/commits/07b43d5877ca8c9a1be3aad44447b58d420d83ee
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/gem-config/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index f9f1addd4c31..c2df319a1016 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -507,6 +507,13 @@ in
         '';
   };
 
+  vpim = attrs: {
+    dontBuild = false;
+    postPatch = ''
+      sed 1i'# encoding: ISO-8859-1' -i lib/vpim/vcard.rb
+    '';
+  };
+
   uuid4r = attrs: {
     buildInputs = [ which libossp_uuid ];
   };
