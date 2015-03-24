From: "Alexander Flatter" <flatter@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Add meta information to heroku toolbelt
Date: Tue, 24 Mar 2015 10:04:44 +0000
Message-ID: <6964.patch.be71c0871c7e@nixpkgs.nixlore.dev>
In-Reply-To: <6964@nixpkgs.nixlore.dev>
References: <6964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6964/commits/be71c0871c7edebc72367b1ce1f95ea10af609df
X-GitHub-Login: aflatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                       | 2 ++
 pkgs/development/tools/heroku/default.nix | 8 ++++++++
 2 files changed, 10 insertions(+)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 0d42ca79987a..bbd89c74eb7d 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -8,6 +8,7 @@
   abaldeau = "Andreas Baldeau <andreas@baldeau.net>";
   abbradar = "Nikolay Amiantov <ab@fmap.me>";
   aforemny = "Alexander Foremny <alexanderforemny@googlemail.com>";
+  aflatter = "Alexander Flatter <flatter@fastmail.fm>";
   aherrmann = "Andreas Herrmann <andreash87@gmx.ch>";
   ak = "Alexander Kjeldaas <ak@formalprivacy.com>";
   akc = "Anders Claesson <akc@akc.is>";
@@ -134,6 +135,7 @@
   meditans = "Carlo Nucera <meditans@gmail.com>";
   meisternu = "Matt Miemiec <meister@krutt.org>";
   michelk = "Michel Kuhlmann <michel@kuhlmanns.info>";
+  mirdhyn = "Merlin Gaillard <mirdhyn@gmail.com>";
   mschristiansen = "Mikkel Christiansen <mikkel@rheosystems.com>";
   modulistic = "Pablo Costa <modulistic@gmail.com>";
   mornfall = "Petr Ročkai <me@mornfall.net>";
diff --git a/pkgs/development/tools/heroku/default.nix b/pkgs/development/tools/heroku/default.nix
index d9767ee166c0..a160e44b9ac2 100644
--- a/pkgs/development/tools/heroku/default.nix
+++ b/pkgs/development/tools/heroku/default.nix
@@ -1,9 +1,17 @@
 { stdenv, fetchurl, postgresql, ruby }:
 
+with stdenv.lib;
 stdenv.mkDerivation rec {
   version = "3.30.3";
   name = "heroku-${version}";
 
+  meta = {
+    homepage = "https://toolbelt.heroku.com";
+    description = "Everything you need to get started using Heroku";
+    maintainers = with maintainers; [ aflatter mirdhyn ];
+    license = licenses.mit;
+  };
+
   src = fetchurl {
     url = "https://s3.amazonaws.com/assets.heroku.com/heroku-client/heroku-client-${version}.tgz";
     sha256 = "0m9l04syli4ripkh37lwk0hq4silnp830ddsk3ph77iymzh2iz1f";
