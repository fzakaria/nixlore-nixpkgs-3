From: "Jason \"Don\" O'Conal" <lovek323@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruby-1.9: disable tk when compiling on darwin
Date: Tue, 18 Jun 2013 04:01:20 +0000
Message-ID: <641.patch.02eef5b0f45c@nixpkgs.nixlore.dev>
In-Reply-To: <641@nixpkgs.nixlore.dev>
References: <641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/641/commits/02eef5b0f45c614dd30ac515a7ffc16c550e17eb
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/ruby-19.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/ruby/ruby-19.nix b/pkgs/development/interpreters/ruby/ruby-19.nix
index 090bb0c1bce7..afe9066dd081 100644
--- a/pkgs/development/interpreters/ruby/ruby-19.nix
+++ b/pkgs/development/interpreters/ruby/ruby-19.nix
@@ -40,7 +40,10 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
   patches = [ ./ruby19-parallel-install.patch ];
 
-  configureFlags = ["--enable-shared" "--enable-pthread"];
+  configureFlags = [ "--enable-shared" "--enable-pthread" ]
+    # on darwin, we have /usr/include/tk.h -- so the configure script detects
+    # that tk is installed
+    ++ ( if stdenv.isDarwin then [ "--with-out-ext=tk " ] else [ ]);
 
   installFlags = stdenv.lib.optionalString docSupport "install-doc";
   # Bundler tries to create this directory
