From: "Eelco Dolstra" <eelco.dolstra@logicblox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 65/96] gcc-wrapper: Use a real date
Date: Thu, 09 Oct 2014 10:28:59 +0000
Message-ID: <4433.patch.552b10520604@nixpkgs.nixlore.dev>
In-Reply-To: <4433@nixpkgs.nixlore.dev>
References: <4433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4433/commits/552b1052060453ebb6e223722d9915fbf10d6947
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Analogous to the fake timestamp in the Linux kernel build.
---
 pkgs/build-support/gcc-wrapper/gcc-wrapper.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/gcc-wrapper/gcc-wrapper.sh b/pkgs/build-support/gcc-wrapper/gcc-wrapper.sh
index 08c61098809e..11ee85929321 100644
--- a/pkgs/build-support/gcc-wrapper/gcc-wrapper.sh
+++ b/pkgs/build-support/gcc-wrapper/gcc-wrapper.sh
@@ -87,8 +87,8 @@ extraBefore=()
 # When enforcing purity, pretend gcc can't find the current date and
 # time
 if test "$NIX_ENFORCE_PURITY" = "1"; then
-    extraAfter+=('-D__DATE__="??? ?? ????"'
-        '-D__TIME__="??:??:??"'
+    extraAfter+=('-D__DATE__="Jan 01 1970"'
+        '-D__TIME__="00:00:01"'
         -Wno-builtin-macro-redefined)
 fi
 
