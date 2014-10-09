From: "Gergely Risko" <errge@nilcons.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 62/96] Fix __DATE__ and __TIME__ purification in gcc-wrapper
Date: Thu, 09 Oct 2014 10:28:56 +0000
Message-ID: <4433.patch.e766f0b0d090@nixpkgs.nixlore.dev>
In-Reply-To: <4433@nixpkgs.nixlore.dev>
References: <4433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4433/commits/e766f0b0d09006a450c35ca7888c85062f9aabbe
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/gcc-wrapper/gcc-wrapper.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/gcc-wrapper/gcc-wrapper.sh b/pkgs/build-support/gcc-wrapper/gcc-wrapper.sh
index d6e91ebc666a..08c61098809e 100644
--- a/pkgs/build-support/gcc-wrapper/gcc-wrapper.sh
+++ b/pkgs/build-support/gcc-wrapper/gcc-wrapper.sh
@@ -87,8 +87,8 @@ extraBefore=()
 # When enforcing purity, pretend gcc can't find the current date and
 # time
 if test "$NIX_ENFORCE_PURITY" = "1"; then
-    extraAfter+=('-D__DATE__=??? ?? ????'
-        '-D__TIME__=??:??:??'
+    extraAfter+=('-D__DATE__="??? ?? ????"'
+        '-D__TIME__="??:??:??"'
         -Wno-builtin-macro-redefined)
 fi
 
