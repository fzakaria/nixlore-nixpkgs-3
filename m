From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/orangefs: fix a bug in handle calculation
Date: Sat, 07 Mar 2020 15:00:44 +0000
Message-ID: <81980.patch.04c021d402eb@nixpkgs.nixlore.dev>
In-Reply-To: <81980@nixpkgs.nixlore.dev>
References: <81980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81980/commits/04c021d402ebee4f75bc19e8ca85439f6019dc1f
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrong step size calcuation caused last handle range
to produce a negative number via overflow.
---
 .../services/network-filesystems/orangefs/server.nix     | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/orangefs/server.nix b/nixos/modules/services/network-filesystems/orangefs/server.nix
index 74ebdc134024..29198896969b 100644
--- a/nixos/modules/services/network-filesystems/orangefs/server.nix
+++ b/nixos/modules/services/network-filesystems/orangefs/server.nix
@@ -10,8 +10,11 @@ let
   # Maximum handle number is 2^63
   maxHandle = 9223372036854775806;
 
+  # handles start at 3
+  offset = 3;
+
   # One range of handles for each meta/data instance
-  handleStep = maxHandle / (length aliases) / 2;
+  handleStep = (maxHandle - offset) / (length aliases) / 2;
 
   fileSystems = mapAttrsToList (name: fs: ''
     <FileSystem>
@@ -25,7 +28,7 @@ let
       ${concatStringsSep "\n" (
           imap0 (i: alias:
             let
-              begin = i * handleStep + 3;
+              begin = i * handleStep + offset;
               end = begin + handleStep - 1;
             in "Range ${alias} ${toString begin}-${toString end}") aliases
        )}
@@ -35,7 +38,7 @@ let
       ${concatStringsSep "\n" (
           imap0 (i: alias:
             let
-              begin = i * handleStep + 3 + (length aliases) * handleStep;
+              begin = i * handleStep + (length aliases) * handleStep + offset;
               end = begin + handleStep - 1;
             in "Range ${alias} ${toString begin}-${toString end}") aliases
        )}
