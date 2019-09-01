From: "Roland Freikamp" <rk@simple-is-better.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mkdocs: update meta-information
Date: Sun, 01 Sep 2019 21:51:22 +0000
Message-ID: <67908.patch.32d705a215a4@nixpkgs.nixlore.dev>
In-Reply-To: <67908@nixpkgs.nixlore.dev>
References: <67908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67908/commits/32d705a215a43ae9fe1db3df5517d114f18a61e7
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/tools/documentation/mkdocs/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/tools/documentation/mkdocs/default.nix b/pkgs/development/tools/documentation/mkdocs/default.nix
index 5f3dff95e358..6ecdce336699 100644
--- a/pkgs/development/tools/documentation/mkdocs/default.nix
+++ b/pkgs/development/tools/documentation/mkdocs/default.nix
@@ -36,8 +36,18 @@ buildPythonApplication rec {
   ];
 
   meta = {
+    description = "Project documentation with Markdown / static website generator.";
+    longDescription = ''
+      MkDocs is a fast, simple and downright gorgeous static site generator that's
+      geared towards building project documentation. Documentation source files
+      are written in Markdown, and configured with a single YAML configuration file.
+      
+      MkDocs can also be used to generate general-purpose Websites.
+    '';
     homepage = http://mkdocs.org/;
     description = "Project documentation with Markdown";
     license = lib.licenses.bsd2;
+    platforms = platforms.unix;
+    maintainers = [ maintainers.rkoe ];
   };
 }
