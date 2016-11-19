From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cc-wrapper: don't expand $ in response files
Date: Sat, 19 Nov 2016 22:04:14 +0000
Message-ID: <20561.patch.175461e09b46@nixpkgs.nixlore.dev>
In-Reply-To: <20561@nixpkgs.nixlore.dev>
References: <20561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20561/commits/175461e09b4631d87716308431b5f83fb2db396e
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes the response file handling more consistent with GCC.

For example, a reponse file may contain:

    "-Wl,$ORIGIN"

GCC will treat this as a double quoted string and not expand the
variable reference.  Previously, cc-wrapper would expand the variable
in the same was as if the string was provided on the command line.
---
 pkgs/build-support/cc-wrapper/utils.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/cc-wrapper/utils.sh b/pkgs/build-support/cc-wrapper/utils.sh
index 481d642f9674..aba5f3295a98 100644
--- a/pkgs/build-support/cc-wrapper/utils.sh
+++ b/pkgs/build-support/cc-wrapper/utils.sh
@@ -34,7 +34,7 @@ expandResponseParams() {
             @*)
                 if [ -e "${p:1}" ]; then
                     args=$(<"${p:1}")
-                    eval 'for arg in '$args'; do params+=("$arg"); done'
+                    eval 'for arg in '${args//$/\\$}'; do params+=("$arg"); done'
                 else
                     params+=("$p")
                 fi
