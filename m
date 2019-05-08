From: "Erik Arvstedt" <erik.arvstedt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gem-config: add zlib
Date: Wed, 08 May 2019 15:45:34 +0000
Message-ID: <61148.patch.1e0694f7c92f@nixpkgs.nixlore.dev>
In-Reply-To: <61148@nixpkgs.nixlore.dev>
References: <61148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61148/commits/1e0694f7c92f42e61320af415b8891faa86f3140
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/gem-config/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index af89cb334af2..115739bd404d 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -524,6 +524,10 @@ in
     '';
   };
 
+  zlib = attrs: {
+    buildInputs = [ zlib ];
+  };
+
   zookeeper = attrs: {
     buildInputs = stdenv.lib.optionals stdenv.isDarwin [ darwin.cctools ];
   };
