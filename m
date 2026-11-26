From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] rubyPackages.rugged: fix reproducibility and reduce closure size
Date: Thu, 26 Nov 2026 14:41:07 +0000
Message-ID: <593662.patch.b10ba74ac915@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/b10ba74ac9150eff7df22196d1c2e7c0e9097822
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144107.MCesk8-_XAvLKlsXCimOiSsmMV04nAnSNr42fWZv5cE@z>

---
 pkgs/development/ruby-modules/gem-config/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index 8c074b0f64c0..88b713d30a7a 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -1092,6 +1092,11 @@ in
     ];
     dontUseCmakeConfigure = true;
     buildFlags = [ "--with-ssh" ];
+    # fix reproducibility and reduce closure size:
+    # the build directory of the vendored libgit2 contains (unreproducible) logs and other junk
+    postInstall = ''
+      rm -r $out/lib/ruby/gems/*/gems/rugged-*/vendor/libgit2/build
+    '';
   };
 
   rbtrace =
