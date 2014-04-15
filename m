From: "Alexander Kjeldaas" <ak@formalprivacy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/40] Add a fake date utility together with setup.
Date: Tue, 15 Apr 2014 14:02:23 +0000
Message-ID: <2281.patch.c232efa244cb@nixpkgs.nixlore.dev>
In-Reply-To: <2281@nixpkgs.nixlore.dev>
References: <2281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2281/commits/c232efa244cb0ca38bba6392a7d5a88b609f9b92
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/builder.sh | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/stdenv/generic/builder.sh b/pkgs/stdenv/generic/builder.sh
index e1a8dc152a05..4722f3ce1009 100644
--- a/pkgs/stdenv/generic/builder.sh
+++ b/pkgs/stdenv/generic/builder.sh
@@ -5,10 +5,22 @@ for i in $initialPath; do
 done
 
 mkdir $out
+mkdir $out/bin
 
 echo "$preHook" > $out/setup
 cat "$setup" >> $out/setup
 
+real_date=$(type -Pa date | sed 1d)
+
+if test -n "$real_date"; then
+    cat >$out/bin/date <<EOF
+#!$shell
+exec $real_date -d0 "\$@"
+EOF
+    chmod +x $out/bin/date
+    initialPath="$out $initialPath"
+fi
+
 sed -e "s^@initialPath@^$initialPath^g" \
     -e "s^@gcc@^$gcc^g" \
     -e "s^@shell@^$shell^g" \
