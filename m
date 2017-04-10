From: "pajowu" <git@ca.pajowu.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] browserpass: add support for firefox
Date: Mon, 10 Apr 2017 18:10:52 +0000
Message-ID: <24803.patch.b4caf7a11e89@nixpkgs.nixlore.dev>
In-Reply-To: <24803@nixpkgs.nixlore.dev>
References: <24803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24803/commits/b4caf7a11e8943e0263df41ba8dd9f21ff18f58e
X-GitHub-Login: pajowu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/browserpass/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/browserpass/default.nix b/pkgs/tools/security/browserpass/default.nix
index 6f3ae87c24d8..6d14abbb34a7 100644
--- a/pkgs/tools/security/browserpass/default.nix
+++ b/pkgs/tools/security/browserpass/default.nix
@@ -22,7 +22,7 @@ buildGoPackage rec {
       sed -e "s!%%replace%%!$host_file!" go/src/${goPackagePath}/firefox/host.json > firefox-host.json
 
       install -D chrome-host.json $bin/etc/chrome-host.json
-      install -D firefox-host.json $bin/etc/firefox-host.json
+      install -D firefox-host.json $bin/lib/mozilla/native-messaging-hosts/com.dannyvankooten.browserpass.json
   '';
 
   meta = {
@@ -32,4 +32,4 @@ buildGoPackage rec {
     license = stdenv.lib.licenses.mit;
     platforms = stdenv.lib.platforms.linux ++ stdenv.lib.platforms.darwin;
   };
-}
\ No newline at end of file
+}
