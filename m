From: "Christian Theune" <ct@gocept.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix accidentally checked-in tracing output.
Date: Sun, 27 Jul 2014 10:56:22 +0000
Message-ID: <3387.patch.f2162097e3aa@nixpkgs.nixlore.dev>
In-Reply-To: <3387@nixpkgs.nixlore.dev>
References: <3387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3387/commits/f2162097e3aa0ceb97fffaade8809dd447bd946b
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/generic/wrap.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/generic/wrap.sh b/pkgs/development/python-modules/generic/wrap.sh
index 02f13700ce45..dda9f4877f67 100644
--- a/pkgs/development/python-modules/generic/wrap.sh
+++ b/pkgs/development/python-modules/generic/wrap.sh
@@ -25,7 +25,7 @@ wrapPythonProgramsIn() {
         if head -n1 "$i" | grep -q '/python\|/pypy'; then
             # dont wrap EGG-INFO scripts since they are called from python
             if echo "$i" | grep -v EGG-INFO/scripts; then
-                echo "wrapping \`$i'... asdf"
+                echo "wrapping \`$i'..."
                 sed -i "$i" -e "/^#\!/a import sys; sys.argv[0] = '$(basename $i)'"
                 wrapProgram "$i" \
                     --prefix PYTHONPATH ":" $program_PYTHONPATH \
