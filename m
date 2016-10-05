From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] While patching shebangs in source, keep the modification date
Date: Wed, 05 Oct 2016 13:25:45 +0000
Message-ID: <19254.patch.1eeb4b3c5117@nixpkgs.nixlore.dev>
In-Reply-To: <19254@nixpkgs.nixlore.dev>
References: <19254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19254/commits/1eeb4b3c511757b757339d7e43f31cba8355c6df
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise this triggers automake/autoconf/m4 dependencies that
are redundant because of the trivial change.
---
 pkgs/build-support/setup-hooks/patch-shebangs.sh | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
index c51fce708f35..50c1e391c33d 100644
--- a/pkgs/build-support/setup-hooks/patch-shebangs.sh
+++ b/pkgs/build-support/setup-hooks/patch-shebangs.sh
@@ -59,7 +59,9 @@ patchShebangs() {
                 echo "$f: interpreter directive changed from \"$oldInterpreterLine\" to \"$newInterpreterLine\""
                 # escape the escape chars so that sed doesn't interpret them
                 escapedInterpreterLine=$(echo "$newInterpreterLine" | sed 's|\\|\\\\|g')
+                mod_time=$(stat --format=%y "$f")
                 sed -i -e "1 s|.*|#\!$escapedInterpreterLine|" "$f"
+                touch -d "$mod_time" "$f"
             fi
         fi
     done
