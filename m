From: "Patrick Elliott" <patrick.d.elliott@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Added build dependency for git-ssb
Date: Tue, 30 Oct 2018 16:53:30 +0000
Message-ID: <49473.patch.0d31d343b0cb@nixpkgs.nixlore.dev>
In-Reply-To: <49473@nixpkgs.nixlore.dev>
References: <49473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49473/commits/0d31d343b0cb379d11283debc9776e48522d1981
X-GitHub-Login: patrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/default-v8.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/node-packages/default-v8.nix b/pkgs/development/node-packages/default-v8.nix
index 020992c86844..be9aafe47415 100644
--- a/pkgs/development/node-packages/default-v8.nix
+++ b/pkgs/development/node-packages/default-v8.nix
@@ -49,6 +49,10 @@ nodePackages // {
     buildInputs = [ pkgs.phantomjs2 ];
   };
 
+  git-ssb = nodePackages.git-ssb.override {
+    buildInputs = [ nodePackages.node-gyp-build ];
+  };
+
   node-inspector = nodePackages.node-inspector.override {
     buildInputs = [ nodePackages.node-pre-gyp ];
   };
