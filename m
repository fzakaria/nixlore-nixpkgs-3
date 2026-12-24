From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.customisation: use findFirst in callPackageWith error path
Date: Thu, 24 Dec 2026 11:52:06 +0000
Message-ID: <606878.patch.a6143bd91784@nixpkgs.nixlore.dev>
In-Reply-To: <606878@nixpkgs.nixlore.dev>
References: <606878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606878/commits/a6143bd91784820fbb437f579ecab4d471bc0d41
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini)
---
 lib/customisation.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index c0f41db0ecba..767b542d550b 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -15,6 +15,7 @@ let
     elemAt
     extends
     filter
+    findFirst
     flatten
     functionArgs
     head
@@ -274,10 +275,10 @@ rec {
         autoArgs: fn: args: fargs: unpassedArgs:
         let
           # The first missing arg
-          arg = head (
+          arg = findFirst (name: !fargs.${name}) (throw "callPackageWith: internal error: no missing arg") (
             # Filter out the default args. We did a similar computation in the
             # happy path, but we're okay recomputing it in an error case
-            filter (name: !fargs.${name}) (attrNames unpassedArgs)
+            attrNames unpassedArgs
           );
           # Get a list of suggested argument names for a given missing one
           getSuggestions =
