From: =?utf-8?q?Bastian_K=C3=B6cher?= <git@kchr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] browserpass: Fix usage as Firefox plugin
Date: Mon, 03 Feb 2020 23:11:57 +0000
Message-ID: <79190.patch.40b978ca0ad2@nixpkgs.nixlore.dev>
In-Reply-To: <79190@nixpkgs.nixlore.dev>
References: <79190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79190/commits/40b978ca0ad2fdb65b766dde99b8f951341a63c7
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When the firefox-wrapper binds native plugins here:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/browsers/firefox/wrapper.nix#L159
it uses lndir. The problem is that derivation internal symlinks are
relative. Thus, lndir will point to a file that is a relative link and
that will fail at runtime.
---
 pkgs/tools/security/browserpass/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/security/browserpass/default.nix b/pkgs/tools/security/browserpass/default.nix
index 966383163e60..85c153cd295b 100644
--- a/pkgs/tools/security/browserpass/default.nix
+++ b/pkgs/tools/security/browserpass/default.nix
@@ -44,6 +44,10 @@ buildGoModule rec {
     ln -s $out/lib/browserpass/hosts/firefox/*.json $out/lib/mozilla/native-messaging-hosts
   '';
 
+  # Don't rewrite symlinks to be relative to the derivation
+  # This is required to make browserpass work in firefox
+  dontRewriteSymlinks = 1;
+
   meta = with lib; {
     description = "Browserpass native client app";
     homepage = https://github.com/browserpass/browserpass-native;
