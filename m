From: "Eelco Dolstra" <eelco.dolstra@logicblox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/47] Fix unzip setup hook
Date: Thu, 09 Oct 2014 13:58:27 +0000
Message-ID: <4438.patch.42ee2261841c@nixpkgs.nixlore.dev>
In-Reply-To: <4438@nixpkgs.nixlore.dev>
References: <4438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4438/commits/42ee2261841c754c44e04f7ec9fee4fd62a69696
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/archivers/unzip/setup-hook.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/archivers/unzip/setup-hook.sh b/pkgs/tools/archivers/unzip/setup-hook.sh
index 4cad0fe7e91b..4055d2fab512 100644
--- a/pkgs/tools/archivers/unzip/setup-hook.sh
+++ b/pkgs/tools/archivers/unzip/setup-hook.sh
@@ -1,5 +1,5 @@
 unpackCmdHooks+=(_tryUnzip)
 _tryUnzip() {
-    if ! [[ "foo.zip" =~ \.zip$ ]]; then return 1; fi
+    if ! [[ "$curSrc" =~ \.zip$ ]]; then return 1; fi
     unzip -qq "$curSrc"
 }
