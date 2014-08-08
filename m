From: "Jascha Geerds" <jg@ekby.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Refactoring
Date: Fri, 08 Aug 2014 15:43:57 +0000
Message-ID: <3495.patch.efbb5de1c50b@nixpkgs.nixlore.dev>
In-Reply-To: <3495@nixpkgs.nixlore.dev>
References: <3495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3495/commits/efbb5de1c50b8b9ff05713e7c3ab170a9652cc07
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d2fcaed4c43d..46bed87a3b6d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8168,14 +8168,26 @@ rec {
     patchPhase = ''
       substituteInPlace "virtualenvwrapper.sh" --replace "which" "${pkgs.which}/bin/which"
       substituteInPlace "virtualenvwrapper_lazy.sh" --replace "which" "${pkgs.which}/bin/which"
+    '';
 
+    postInstall = ''
       # This might look like a dirty hack but we can't use the makeWrapper function because
       # the wrapped file were then called via "exec". The virtualenvwrapper shell scripts
       # aren't normal executables. Instead, the user has to evaluate them.
+
       for file in "virtualenvwrapper.sh" "virtualenvwrapper_lazy.sh"; do
-        # Insert the required PATH & PYTHONPATH variables right on the top
-        sed -i "2iexport PATH=$PATH:\$PATH" "$file"
-        sed -i "3iexport PYTHONPATH=$PYTHONPATH:$(toPythonPath $out):\$PYTHONPATH" "$file"
+        local wrapper="$out/bin/$file"
+        local wrapped="$out/bin/.$file-wrapped"
+        mv "$wrapper" "$wrapped"
+
+        cat > "$wrapper" <<- EOF
+	export PATH=$PATH:\$PATH
+	export PYTHONPATH=$PYTHONPATH:$(toPythonPath $out):\$PYTHONPATH
+	source "$wrapped"
+	EOF
+
+        chmod -x "$wrapped"
+        chmod +x "$wrapper"
       done
     '';
 
