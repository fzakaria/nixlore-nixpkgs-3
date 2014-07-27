From: "Christian Theune" <ct@gocept.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python: fix argv[0] for wrapped console_scripts.
Date: Sun, 27 Jul 2014 10:56:21 +0000
Message-ID: <3387.patch.f4b1dcbd9329@nixpkgs.nixlore.dev>
In-Reply-To: <3387@nixpkgs.nixlore.dev>
References: <3387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3387/commits/f4b1dcbd9329f319af015f0521540b31b68ac874
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously programs would see '.<program>-wrapped' as their program name. This is a workaround
but should be reasonably safe and reliable.
---
 pkgs/development/python-modules/generic/wrap.sh | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/generic/wrap.sh b/pkgs/development/python-modules/generic/wrap.sh
index 282aeca9ed1c..02f13700ce45 100644
--- a/pkgs/development/python-modules/generic/wrap.sh
+++ b/pkgs/development/python-modules/generic/wrap.sh
@@ -25,7 +25,8 @@ wrapPythonProgramsIn() {
         if head -n1 "$i" | grep -q '/python\|/pypy'; then
             # dont wrap EGG-INFO scripts since they are called from python
             if echo "$i" | grep -v EGG-INFO/scripts; then
-                echo "wrapping \`$i'..."
+                echo "wrapping \`$i'... asdf"
+                sed -i "$i" -e "/^#\!/a import sys; sys.argv[0] = '$(basename $i)'"
                 wrapProgram "$i" \
                     --prefix PYTHONPATH ":" $program_PYTHONPATH \
                     --prefix PATH ":" $program_PATH
