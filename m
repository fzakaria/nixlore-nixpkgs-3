From: "Nick Novitski" <nick@expo.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] yarn2nix: exit with error status on errors
Date: Sat, 05 May 2018 00:12:59 +0000
Message-ID: <39992.patch.ac2b5cb15f62@nixpkgs.nixlore.dev>
In-Reply-To: <39992@nixpkgs.nixlore.dev>
References: <39992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39992/commits/ac2b5cb15f62974b9e70e26c0b36dc44b4fe17e6
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/yarn2nix/bin/yarn2nix.js | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/yarn2nix/bin/yarn2nix.js b/pkgs/development/tools/yarn2nix/bin/yarn2nix.js
index 3eadea559032..abe4869e906b 100755
--- a/pkgs/development/tools/yarn2nix/bin/yarn2nix.js
+++ b/pkgs/development/tools/yarn2nix/bin/yarn2nix.js
@@ -141,4 +141,7 @@ Promise.all(pkgs.map(updateResolvedSha1)).then(() => {
   if (!options['--no-nix']) {
     generateNix(json.object);
   }
-})
+}).catch((error) => {
+  console.error(error);
+  process.exit(1);
+});
