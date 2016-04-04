From: "Christoph Ruegge" <c.ruegge@math.uni-goettingen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs25pre: call autogen.sh before configuring
Date: Mon, 04 Apr 2016 09:45:52 +0000
Message-ID: <14438.patch.c251f82de940@nixpkgs.nixlore.dev>
In-Reply-To: <14438@nixpkgs.nixlore.dev>
References: <14438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14438/commits/c251f82de940b1408c681f916e79e6b9bcd53c35
X-GitHub-Login: cruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs-25/builder.sh | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/emacs-25/builder.sh b/pkgs/applications/editors/emacs-25/builder.sh
index 984a61df6f3b..545520cca7c0 100644
--- a/pkgs/applications/editors/emacs-25/builder.sh
+++ b/pkgs/applications/editors/emacs-25/builder.sh
@@ -5,6 +5,8 @@ source $stdenv/setup
 # *our* versions, not the ones found in the system, as it would do by default.
 # On other platforms, this appears to be unnecessary.
 preConfigure() {
+    ./autogen.sh
+
     for i in Makefile.in ./src/Makefile.in ./lib-src/Makefile.in ./leim/Makefile.in; do
         substituteInPlace $i --replace /bin/pwd pwd
     done
