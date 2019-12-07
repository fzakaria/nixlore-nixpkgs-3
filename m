From: "Markus S. Wamser" <github-dev@mail2013.wamser.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modules-shrunk: preserve module priorities from build
Date: Sat, 07 Dec 2019 22:07:45 +0000
Message-ID: <75178.patch.8028aa37d6b9@nixpkgs.nixlore.dev>
In-Reply-To: <75178@nixpkgs.nixlore.dev>
References: <75178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75178/commits/8028aa37d6b95b3ae129f70c67441bca191d4abb
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

depmod looks for files modules.order and modules.builtin which are
generated at kernel build time but were previously not passed to
the modules-shrunk derivation
---
 pkgs/build-support/kernel/modules-closure.sh | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/build-support/kernel/modules-closure.sh b/pkgs/build-support/kernel/modules-closure.sh
index 5658094872c8..220f3b00a771 100644
--- a/pkgs/build-support/kernel/modules-closure.sh
+++ b/pkgs/build-support/kernel/modules-closure.sh
@@ -56,4 +56,12 @@ for module in $closure; do
     done
 done
 
+# copy module ordering hints for depmod
+cp $kernel/lib/modules/"$version"/modules.order $out/lib/modules/"$version"/.
+cp $kernel/lib/modules/"$version"/modules.builtin $out/lib/modules/"$version"/.
+
 depmod -b $out -a $version
+
+# remove original hints from final derivation
+rm $out/lib/modules/"$version"/modules.order
+rm $out/lib/modules/"$version"/modules.builtin
