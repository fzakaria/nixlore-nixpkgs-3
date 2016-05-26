From: "Peter Hoeg" <peter@speartail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unbreak tmux on Mac
Date: Thu, 26 May 2016 10:06:30 +0000
Message-ID: <15717.patch.33ef735874a0@nixpkgs.nixlore.dev>
In-Reply-To: <15717@nixpkgs.nixlore.dev>
References: <15717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15717/commits/33ef735874a0534cfd9bc52459bd63abe425f458
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tmux/default.nix | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/tmux/default.nix b/pkgs/tools/misc/tmux/default.nix
index 4f8a5c05b182..90a8e2b4f337 100644
--- a/pkgs/tools/misc/tmux/default.nix
+++ b/pkgs/tools/misc/tmux/default.nix
@@ -35,8 +35,21 @@ stdenv.mkDerivation rec {
     mkdir -p $out/share/bash-completion/completions
     cp -v ${bashCompletion}/completions/tmux $out/share/bash-completion/completions/tmux
 
-    wrapProgram $out/bin/tmux \
-      --set TMUX_TMPDIR \''${XDG_RUNTIME_DIR:-"/run/user/\$(id -u)"}
+    mv $out/bin/tmux $out/bin/.tmux-wrapped
+
+    cat > $out/bin/tmux <<_EOF_
+    #! ${stdenv.shell} -e
+
+    for d in \$TMUX_TMPDIR \$XDG_RUNTIME_DIR /run/user/\$(id -u) \$TMP /tmp ; do
+      if [ -d \$d ] ; then
+        export TMUX_TMPDIR=\$d
+        break
+      fi
+    done
+
+    exec -a "\$0" $out/bin/.tmux-wrapped "\$@"
+    _EOF_
+    chmod 755 $out/bin/tmux
   '';
 
   meta = {
@@ -60,6 +73,6 @@ stdenv.mkDerivation rec {
     license = stdenv.lib.licenses.bsd3;
 
     platforms = stdenv.lib.platforms.unix;
-    maintainers = with stdenv.lib.maintainers; [ thammers fpletz ];
+    maintainers = with stdenv.lib.maintainers; [ thammers fpletz peterhoeg ];
   };
 }
