From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/21] use alphabetic order
Date: Sat, 08 Dec 2018 09:27:51 +0000
Message-ID: <51721.patch.2a8cda1a3a1b@nixpkgs.nixlore.dev>
In-Reply-To: <51721@nixpkgs.nixlore.dev>
References: <51721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51721/commits/2a8cda1a3a1b0beb5c8e3829003aebaa57bcac4f
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/gawk/gawkextlib.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/text/gawk/gawkextlib.nix b/pkgs/tools/text/gawk/gawkextlib.nix
index a19f30d0a327..497ed0461125 100644
--- a/pkgs/tools/text/gawk/gawkextlib.nix
+++ b/pkgs/tools/text/gawk/gawkextlib.nix
@@ -129,18 +129,18 @@ let
       name = "redis";
       extraBuildInputs = [ hiredis ];
     };
-    xml = buildExtension {
+    select = buildExtension {
       inherit gawkextlib;
-      name = "xml";
-      extraBuildInputs = [ expat libiconv ];
+      name = "select";
     };
     timex = buildExtension {
       inherit gawkextlib;
       name = "timex";
     };
-    select = buildExtension {
+    xml = buildExtension {
       inherit gawkextlib;
-      name = "select";
+      name = "xml";
+      extraBuildInputs = [ expat libiconv ];
     };
   };
 in recurseIntoAttrs (libs // {
