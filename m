From: "Justin Lovinger" <git@justinlovinger.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/30] seadrive-daemon: fix segfault
Date: Mon, 12 Aug 2019 20:14:49 +0000
Message-ID: <66540.patch.a87ce2c2664a@nixpkgs.nixlore.dev>
In-Reply-To: <66540@nixpkgs.nixlore.dev>
References: <66540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66540/commits/a87ce2c2664afcfe8b93c3e29c8f47f9db8cb44e
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/seadrive-daemon/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/seadrive-daemon/default.nix b/pkgs/applications/networking/seadrive-daemon/default.nix
index db58d6108a36..438e4669c2ba 100644
--- a/pkgs/applications/networking/seadrive-daemon/default.nix
+++ b/pkgs/applications/networking/seadrive-daemon/default.nix
@@ -31,7 +31,9 @@ in stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    curl
+    (curl.override (oldAttrs: rec {
+      inherit openssl; # seadrive-daemon segfaults if curl uses a different version of openssl
+    }))
     fuse
     libevent_2_0
     libsearpc
