From: "Nick Novitski" <nick@expo.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] yarn2nix: explicitly fail on local dependencies
Date: Sat, 05 May 2018 00:13:00 +0000
Message-ID: <39992.patch.e631fcd6ee0a@nixpkgs.nixlore.dev>
In-Reply-To: <39992@nixpkgs.nixlore.dev>
References: <39992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39992/commits/e631fcd6ee0a873b2afa7f96e5beba190cba8760
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/yarn2nix/bin/yarn2nix.js | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/yarn2nix/bin/yarn2nix.js b/pkgs/development/tools/yarn2nix/bin/yarn2nix.js
index abe4869e906b..90ec8c7dca07 100755
--- a/pkgs/development/tools/yarn2nix/bin/yarn2nix.js
+++ b/pkgs/development/tools/yarn2nix/bin/yarn2nix.js
@@ -37,8 +37,11 @@ function generateNix(lockedDependencies) {
 
   for (var depRange in lockedDependencies) {
     let dep = lockedDependencies[depRange];
-
     let depRangeParts = depRange.split('@');
+    if (depRangeParts[1].startsWith('file:')) {
+      throw new Error(`${depRange} is a local dependency`)
+    }
+
     let [url, sha1] = dep["resolved"].split("#");
     let file_name = path.basename(url)
 
