From: "Simon Jagoe" <simon@simonjagoe.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Rewrite RPATH of nokogiri.so to reference $out/opt/vagrant/embedded/lib
Date: Sat, 07 Mar 2015 21:40:40 +0000
Message-ID: <6701.patch.5b4f34188896@nixpkgs.nixlore.dev>
In-Reply-To: <6701@nixpkgs.nixlore.dev>
References: <6701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6701/commits/5b4f34188896c0dadd706d09bb3e449dcb4c8ec8
X-GitHub-Login: sjagoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/vagrant/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/tools/vagrant/default.nix b/pkgs/development/tools/vagrant/default.nix
index 44cb5fef90e4..d5a2cfe1e9cc 100644
--- a/pkgs/development/tools/vagrant/default.nix
+++ b/pkgs/development/tools/vagrant/default.nix
@@ -86,6 +86,11 @@ stdenv.mkDerivation rec {
     ln -s ${libxslt}/bin/xslt-config opt/vagrant/embedded/bin
     ln -s ${libxslt}/bin/xsltproc opt/vagrant/embedded/bin
 
+    # rewrite RPATH of embedded libraries to reference the embedded lib
+    # directory
+    patchelf --set-rpath "\$ORIGIN/../lib:\$ORIGIN/../../../../../lib" \
+        "$out/opt/vagrant/embedded/gems/gems/nokogiri-1.6.3.1/lib/nokogiri/nokogiri.so"
+
     mkdir -p "$out"
     cp -r opt "$out"
     cp -r usr/bin "$out"
