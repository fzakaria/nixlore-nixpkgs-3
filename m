From: "Joachim Schiele" <js@lastlog.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] error message honores nested dots in attribute path elements
Date: Tue, 17 Apr 2018 11:29:30 +0000
Message-ID: <39060.patch.54145da92dd7@nixpkgs.nixlore.dev>
In-Reply-To: <39060@nixpkgs.nixlore.dev>
References: <39060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39060/commits/54145da92dd7afd8aef4644e02ee27fe26df94c7
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

while using submodules we encountered that if the value is used but was not assigned
one would see this incorrect error message:

  error: The option `nixcloud.TLS.certs.example.com.mode' is used but not defined.

this patch fixes it to:

  error: The option `nixcloud.TLS.certs."example.com".mode' is used but not defined.

please also backport to 18.03
---
 lib/options.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/lib/options.nix b/lib/options.nix
index 9446eca36778..41eed1397ebe 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -127,7 +127,18 @@ rec {
 
 
   /* Helper functions. */
-  showOption = concatStringsSep ".";
+  showOption = let
+    contains = c: str:
+      if ((builtins.stringLength str) == 0) then
+        false
+      else (
+        if (hasPrefix c str) then
+          true
+        else
+          contains c (substring 1 (builtins.stringLength str) str)
+      );
+  in x: concatStringsSep "." (map (el: if (contains "." el) then ''"${el}"'' else el) x);
+
   showFiles = files: concatStringsSep " and " (map (f: "`${f}'") files);
   unknownModule = "<unknown-file>";
 
