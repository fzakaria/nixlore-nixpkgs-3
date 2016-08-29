From: "Stefan Siegl" <stesie@brokenpipe.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] idea.phpstorm10: init at 10.0.4
Date: Mon, 29 Aug 2016 21:06:48 +0000
Message-ID: <18098.patch.7a5239fddc4d@nixpkgs.nixlore.dev>
In-Reply-To: <18098@nixpkgs.nixlore.dev>
References: <18098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18098/commits/7a5239fddc4dd8461179e9d272efd0aa7e1576fc
X-GitHub-Login: stesie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(moved from idea.phpstorm)
---
 pkgs/applications/editors/idea/default.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/applications/editors/idea/default.nix b/pkgs/applications/editors/idea/default.nix
index ba987b059e91..732ad1ba88f9 100644
--- a/pkgs/applications/editors/idea/default.nix
+++ b/pkgs/applications/editors/idea/default.nix
@@ -238,6 +238,19 @@ in
     wmClass = "jetbrains-phpstorm";
   };
 
+  phpstorm10 = buildPhpStorm rec {
+    name = "phpstorm-${version}";
+    version = "10.0.4";
+    description = "Professional IDE for Web and PHP developers";
+    license = stdenv.lib.licenses.unfree;
+    src = fetchurl {
+      url = "https://download.jetbrains.com/webide/PhpStorm-${version}.tar.gz";
+      sha256 = "0fi042zvjpg5pn2mnhj3bbrdkl1b9vmhpf2l6ca4nr0rhjjv7dsm";
+    };
+    wmClass = "jetbrains-phpstorm";
+  };
+
+
   webstorm = buildWebStorm rec {
     name = "webstorm-${version}";
     version = "10.0.5";
