From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] udpt: fix build with fortify hardening
Date: Sun, 02 Oct 2016 20:15:22 +0000
Message-ID: <19171.patch.c6612df37a13@nixpkgs.nixlore.dev>
In-Reply-To: <19171@nixpkgs.nixlore.dev>
References: <19171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19171/commits/c6612df37a13e72f7a105bda9fcf8b1ebd8e9784
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/udpt/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/servers/udpt/default.nix b/pkgs/servers/udpt/default.nix
index 2abb64ac9820..4fc4ccff177e 100644
--- a/pkgs/servers/udpt/default.nix
+++ b/pkgs/servers/udpt/default.nix
@@ -17,6 +17,12 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ boost sqlite ];
 
+  postPatch = ''
+    # Enabling optimization (implied by fortify hardening) causes htons
+    # to be re-defined as a macro, turning this use of :: into a syntax error.
+    sed -i '104a#undef htons' src/udpTracker.cpp
+  '';
+
   installPhase = ''
     mkdir -p $out/bin $out/etc/
     cp udpt $out/bin
