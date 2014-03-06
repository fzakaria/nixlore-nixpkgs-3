From: "Dario Bertini" <berdario@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Forgot to wrap all the other ansible binaries
Date: Thu, 06 Mar 2014 11:26:18 +0000
Message-ID: <1886.patch.2e7c6f178f6d@nixpkgs.nixlore.dev>
In-Reply-To: <1886@nixpkgs.nixlore.dev>
References: <1886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1886/commits/2e7c6f178f6d50cfabf8d883aa9a8abace6ef997
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aca441f5e4d2..dded709ce2aa 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -359,7 +359,13 @@ pythonPackages = modules // import ./python-packages-generated.nix {
       ${python}/bin/${python.executable} setup.py install --prefix="$out"
     '';
 
-    postInstall = ''wrapProgram "$out/bin/ansible" --set ANSIBLE_LIBRARY "$out/share/ansible"'';
+    postInstall = ''
+      wrapProgram "$out/bin/ansible" --set ANSIBLE_LIBRARY "$out/share/ansible";
+      wrapProgram "$out/bin/ansible-doc" --set ANSIBLE_LIBRARY "$out/share/ansible";
+      wrapProgram "$out/bin/ansible-galaxy" --set ANSIBLE_LIBRARY "$out/share/ansible";
+      wrapProgram "$out/bin/ansible-playbook" --set ANSIBLE_LIBRARY "$out/share/ansible";
+      wrapProgram "$out/bin/ansible-pull" --set ANSIBLE_LIBRARY "$out/share/ansible";
+    '';
 
     doCheck = false;
 
