From: "shak-mar" <shakmar@openmailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python/wrap.sh: Fix reference to magicalSedExpression
Date: Fri, 16 Jun 2017 07:54:32 +0000
Message-ID: <26616.patch.42759ca10f06@nixpkgs.nixlore.dev>
In-Reply-To: <26616@nixpkgs.nixlore.dev>
References: <26616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26616/commits/42759ca10f067c13f5f2ae362c3609640c62d9a9
X-GitHub-Login: photm5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/wrap.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/wrap.sh b/pkgs/development/interpreters/python/wrap.sh
index 1c74e612b559..71d31e273382 100644
--- a/pkgs/development/interpreters/python/wrap.sh
+++ b/pkgs/development/interpreters/python/wrap.sh
@@ -30,7 +30,7 @@ patchPythonScript() {
 
     # The magicalSedExpression will invoke a "$(basename "$f")", so
     # if you change $f to something else, be sure to also change it
-    # in pkgs/top-level/python-packages.nix!
+    # in wrap-python.nix!
     # It also uses $program_PYTHONPATH.
     sed -i "$f" -re '@magicalSedExpression@'
 }
