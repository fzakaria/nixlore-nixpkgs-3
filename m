From: =?utf-8?q?Anselm_Sch=C3=BCler?= <mail@anselmschueler.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cacert: do not make cert bundles executable
Date: Sun, 27 Dec 2026 18:05:32 +0000
Message-ID: <608151.patch.b65acc988592@nixpkgs.nixlore.dev>
In-Reply-To: <608151@nixpkgs.nixlore.dev>
References: <608151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608151/commits/b65acc988592c51da49d35505664788185973117
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cacert/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ca/cacert/package.nix b/pkgs/by-name/ca/cacert/package.nix
index 0c5f16b2ab7a..cd6c25d55ccd 100644
--- a/pkgs/by-name/ca/cacert/package.nix
+++ b/pkgs/by-name/ca/cacert/package.nix
@@ -88,16 +88,16 @@ stdenv.mkDerivation {
   '';
 
   installPhase = ''
-    install -D -t "$out/etc/ssl/certs" ca-bundle.crt
+    install -m a=r -D -t "$out/etc/ssl/certs" ca-bundle.crt
 
     # install standard PEM compatible bundle
-    install -D -t "$out/etc/ssl/certs" ca-no-trust-rules-bundle.crt
+    install -m a=r -D -t "$out/etc/ssl/certs" ca-no-trust-rules-bundle.crt
 
     # install p11-kit specific output to p11kit output
-    install -D -t "$p11kit/etc/ssl/trust-source" ca-bundle.trust.p11-kit
+    install -m a=r -D -t "$p11kit/etc/ssl/trust-source" ca-bundle.trust.p11-kit
 
     # install individual certs in unbundled output
-    install -D -t "$unbundled/etc/ssl/certs" unbundled/*.crt
+    install -m a=r -D -t "$unbundled/etc/ssl/certs" unbundled/*.crt
 
     # install hashed certs in hashed output
     # use cp as install doesn't copy symlinks
