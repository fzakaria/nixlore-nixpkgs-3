From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] freetype: disable Infinality patches by default
Date: Mon, 24 Mar 2014 14:56:20 +0000
Message-ID: <2020.patch.780dde7c3fea@nixpkgs.nixlore.dev>
In-Reply-To: <2020@nixpkgs.nixlore.dev>
References: <2020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2020/commits/780dde7c3fea5f44104cd2ef01b5ca02f84ed59e
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Infinality patches silently enable patent-encumbered code in
freetype, making the result unredistributable.
---
 pkgs/development/libraries/freetype/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/freetype/default.nix b/pkgs/development/libraries/freetype/default.nix
index 235d7e723746..96b2a7349cc7 100644
--- a/pkgs/development/libraries/freetype/default.nix
+++ b/pkgs/development/libraries/freetype/default.nix
@@ -3,10 +3,14 @@
   # Microsoft, so it is disabled by default.  This option allows it to
   # be enabled.  See http://www.freetype.org/patents.html.
 , useEncumberedCode ? false
-, useInfinality ? true
+, useInfinality ? false
 }:
 
-assert !(useEncumberedCode && useInfinality); # probably wouldn't make sense
+# The Infinality patches enable patent-encumbered code in freetype. This
+# assertion requires the user to acknowledge that they are enabling
+# unredistributable patent-encumbered code. Of course, it is still possible to
+# enable the encumbered code without using Infinality.
+assert (!useInfinality || useEncumberedCode);
 
 let
 
