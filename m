From: "Lane Seppala" <lane@helium.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chefdk: fix build of hitimes on OS X
Date: Wed, 04 May 2016 22:58:44 +0000
Message-ID: <15235.patch.8e97c64ffc51@nixpkgs.nixlore.dev>
In-Reply-To: <15235@nixpkgs.nixlore.dev>
References: <15235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15235/commits/8e97c64ffc51771acbbe5dc3de4dcbf7a22918a9
X-GitHub-Login: lseppala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/gem-config/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index 72e483bc77d3..1349a4a53ac5 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -57,6 +57,12 @@ in
     buildInputs = [ gpgme ];
   };
 
+  hitimes = attrs: {
+    buildInputs =
+      stdenv.lib.optionals stdenv.isDarwin
+        [ darwin.apple_sdk.frameworks.CoreServices ];
+  };
+
   # note that you need version >= v3.16.14.8,
   # otherwise the gem will fail to link to the libv8 binary.
   # see: https://github.com/cowboyd/libv8/pull/161
