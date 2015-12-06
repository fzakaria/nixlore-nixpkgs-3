From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] nixos/acme: Improve documentation
Date: Sun, 06 Dec 2015 16:14:59 +0000
Message-ID: <11506.patch.0517d59a66f6@nixpkgs.nixlore.dev>
In-Reply-To: <11506@nixpkgs.nixlore.dev>
References: <11506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11506/commits/0517d59a66f613471f478d0497aa5adb5dccfcdc
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/acme.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
index 72eac82defa3..37e4c2876231 100644
--- a/nixos/modules/security/acme.nix
+++ b/nixos/modules/security/acme.nix
@@ -21,14 +21,18 @@ let
 
       validMin = mkOption {
         type = types.int;
-        default = 2592000;
+        default = 30 * 24 * 3600;
         description = "Minimum remaining validity before renewal in seconds.";
       };
 
       renewInterval = mkOption {
         type = types.str;
         default = "weekly";
-        description = "Systemd calendar expression when to check for renewal. See systemd.time(7).";
+        description = ''
+          Systemd calendar expression when to check for renewal. See
+          <citerefentry><refentrytitle>systemd.time</refentrytitle>
+          <manvolnum>5</manvolnum></citerefentry>.
+        '';
       };
 
       email = mkOption {
