From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] fixup! plemora: init at 1.0.0
Date: Sat, 29 Jun 2019 19:36:24 +0000
Message-ID: <63930.patch.0af1eb2a64aa@nixpkgs.nixlore.dev>
In-Reply-To: <63930@nixpkgs.nixlore.dev>
References: <63930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63930/commits/0af1eb2a64aaf1be417ba335bd1e61522fbc4587
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/plemora/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/web-apps/plemora/default.nix b/pkgs/servers/web-apps/plemora/default.nix
index a0d805cc028e..7db7d0b427ed 100644
--- a/pkgs/servers/web-apps/plemora/default.nix
+++ b/pkgs/servers/web-apps/plemora/default.nix
@@ -1,4 +1,10 @@
-{ stdenv, pkgs, lib, buildMix, fetchgit, ... }:
+{ stdenv
+, pkgs
+, lib
+, buildMix
+, fetchgit
+, git
+, ... }:
 
 buildMix rec {
   name    = "plemora";
@@ -10,6 +16,8 @@ buildMix rec {
     sha256 = "0bgdzbl7jd9lk7amnadpwy2fsqchz2vls3qymllgl917gn6a7r2j";
   };
 
+  nativeBuildInputs = [ git ]; # does not work as expected
+
   meta = with lib; {
     homepage        = "https://git.pleroma.social";
     maintainer      = [ maintainers.matthiasbeyer ];
