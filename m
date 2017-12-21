From: "samvher" <samvherwaarden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] idris-modules: clarify usage of with-packages
Date: Thu, 21 Dec 2017 08:05:48 +0000
Message-ID: <32925.patch.40442fbfec57@nixpkgs.nixlore.dev>
In-Reply-To: <32925@nixpkgs.nixlore.dev>
References: <32925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32925/commits/40442fbfec575faf776de4b0536c88d5d0788b68
X-GitHub-Login: samvher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It took me a really long time (almost a day) to figure out how to use this, being unfamiliar with the way idris uses packages and with limited experience with nix expressions. The usage turned out to be rather simple but it would help if it's spelled out more. Also, if I actually include prelude and base in the desired libraries I get an error so I think that remark can be removed.
---
 pkgs/development/idris-modules/README.md | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/idris-modules/README.md b/pkgs/development/idris-modules/README.md
index 005ed3602851..361ca7fb756f 100644
--- a/pkgs/development/idris-modules/README.md
+++ b/pkgs/development/idris-modules/README.md
@@ -34,6 +34,12 @@ Mostly for internal use.
 with-packages
 -------------
 
-Bundle idris together with a list of packages. Because idris currently
-only supports a single directory in its library path, you must include
-all desired libraries here, including `prelude` and `base`.
\ No newline at end of file
+Bundle idris together with a list of packages. Example usage:
+
+    $ nix-shell -p "idrisPackages.with-packages [ idrisPackages.lightyear ]"
+
+Note that you still have to explicitly make the packages available to
+idris when you run the interpreter, so to make lightyear accessible you
+would start idris with the following command:
+
+    $ idris -p lightyear
