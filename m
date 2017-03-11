From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] debian-patches.sh: shellcheck fix
Date: Sat, 11 Mar 2017 16:46:17 +0000
Message-ID: <23759.patch.692e8ae74d8d@nixpkgs.nixlore.dev>
In-Reply-To: <23759@nixpkgs.nixlore.dev>
References: <23759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23759/commits/692e8ae74d8db8b0c50d57620e11840ec3851a19
X-GitHub-Login: butterflya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/debian-patches.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/scripts/debian-patches.sh b/maintainers/scripts/debian-patches.sh
index fac22b9e7f1d..dd1592aac89e 100755
--- a/maintainers/scripts/debian-patches.sh
+++ b/maintainers/scripts/debian-patches.sh
@@ -23,7 +23,7 @@ in
 EOF
 for ((i=1;i < ${#deb_patches[@]}; ++i)); do
     url=${prefix}/${deb_patches[$i]}
-    sha256=$(nix-prefetch-url $url) &&
+    sha256=$(nix-prefetch-url "$url") &&
     echo '  {'
     echo "    url = \"\${prefix}/${deb_patches[$i]}\";"
     echo "    sha256 = \"$sha256\";"
