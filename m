From: "Tobias Pflug" <tobias.pflug@holidaycheck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add npm2nix to v6.x nodePackages
Date: Wed, 02 Nov 2016 17:20:31 +0000
Message-ID: <20102.patch.1b78ae4b6a17@nixpkgs.nixlore.dev>
In-Reply-To: <20102@nixpkgs.nixlore.dev>
References: <20102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20102/commits/1b78ae4b6a172f8deed17b4a95ea1625cfb35e97
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/default-v6.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/node-packages/default-v6.nix b/pkgs/development/node-packages/default-v6.nix
index 12fbaced770a..8e6aeac96835 100644
--- a/pkgs/development/node-packages/default-v6.nix
+++ b/pkgs/development/node-packages/default-v6.nix
@@ -29,10 +29,14 @@ nodePackages // {
         sha1 = "26220f7e43ee3c0d714860db61c4d0ecc9bb3d89";
       }} $TMPDIR/webdrvr/chromedriver_linux64.zip
     '';
-    
+
     dontNpmInstall = true; # We face an error with underscore not found, but the package will work fine if we ignore this.
   });
 
+  npm2nix = nodePackages."npm2nix-git://github.com/NixOS/npm2nix.git#5.12.0".override {
+    postInstall = "npm run-script prepublish";
+  };
+
   bower2nix = nodePackages.bower2nix.override (oldAttrs: {
     buildInputs = oldAttrs.buildInputs ++ [ pkgs.makeWrapper ];
     postInstall = ''
