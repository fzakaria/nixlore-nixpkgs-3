From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] spidermonkey_1_8_5: explain Darwin incompatibility
Date: Fri, 25 Jan 2019 12:42:53 +0000
Message-ID: <54573.patch.89c536d39975@nixpkgs.nixlore.dev>
In-Reply-To: <54573@nixpkgs.nixlore.dev>
References: <54573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54573/commits/89c536d3997551e31b0b40720ecd636546cdeaa7
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/spidermonkey/1.8.5.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/spidermonkey/1.8.5.nix b/pkgs/development/interpreters/spidermonkey/1.8.5.nix
index 9c81b230ada2..84e81f17913a 100644
--- a/pkgs/development/interpreters/spidermonkey/1.8.5.nix
+++ b/pkgs/development/interpreters/spidermonkey/1.8.5.nix
@@ -66,8 +66,11 @@ stdenv.mkDerivation rec {
     homepage = https://developer.mozilla.org/en/SpiderMonkey;
     # TODO: MPL/GPL/LGPL tri-license.
     maintainers = [ maintainers.goibhniu ];
-    platforms = platforms.linux;
     broken = stdenv.isAarch64; # 2018-08-21, broken since 2017-03-08
+
+    # Can't build on Darwin due to
+    # https://bugzilla.mozilla.org/show_bug.cgi?id=287248
+    platforms = platforms.linux;
   };
 }
 
