From: "Dario Bertini" <berdario@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Comment out the ansible expression and explain what is blocking it from working
Date: Thu, 06 Mar 2014 11:26:19 +0000
Message-ID: <1886.patch.aae5cd917f4f@nixpkgs.nixlore.dev>
In-Reply-To: <1886@nixpkgs.nixlore.dev>
References: <1886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1886/commits/aae5cd917f4fc93a63a86eba30c1b724f6501c3b
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 64 ++++++++++++++++--------------
 1 file changed, 34 insertions(+), 30 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dded709ce2aa..265dcf43ba98 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -344,36 +344,40 @@ pythonPackages = modules // import ./python-packages-generated.nix {
     };
   };
 
-  ansible = buildPythonPackage rec {
-    name = "ansible-1.4.5";
-
-    src = fetchurl {
-      url = "http://pypi.python.org/packages/source/a/ansible/${name}.tar.gz";
-      md5 = "87d3d679e695d10cee35a204e04eb6a8";
-    };
-
-    propagatedBuildInputs = [paramiko jinja2 pyyaml];
-
-    installCommand = ''
-      export ANSIBLE_LIBRARY="$out/share/ansible";
-      ${python}/bin/${python.executable} setup.py install --prefix="$out"
-    '';
-
-    postInstall = ''
-      wrapProgram "$out/bin/ansible" --set ANSIBLE_LIBRARY "$out/share/ansible";
-      wrapProgram "$out/bin/ansible-doc" --set ANSIBLE_LIBRARY "$out/share/ansible";
-      wrapProgram "$out/bin/ansible-galaxy" --set ANSIBLE_LIBRARY "$out/share/ansible";
-      wrapProgram "$out/bin/ansible-playbook" --set ANSIBLE_LIBRARY "$out/share/ansible";
-      wrapProgram "$out/bin/ansible-pull" --set ANSIBLE_LIBRARY "$out/share/ansible";
-    '';
-
-    doCheck = false;
-
-    meta = {
-      homepage = "https://pypi.python.org/pypi/ansible/";
-      description = "Radically simple IT automation";
-    };
-  };
+  # it can deploy ssh keys and seems to work, but all the modules that rely on a shebang to python
+  # (like the setup module, which is used to gather facts and most playbooks depends upon) fail
+  # get patchShebangs to ignore some files might be a way to solve this
+  #
+  #ansible = buildPythonPackage rec {
+  #  name = "ansible-1.4.5";
+  #
+  #  src = fetchurl {
+  #    url = "http://pypi.python.org/packages/source/a/ansible/${name}.tar.gz";
+  #    md5 = "87d3d679e695d10cee35a204e04eb6a8";
+  #  };
+  #
+  #  propagatedBuildInputs = [paramiko jinja2 pyyaml];
+  #
+  #  installCommand = ''
+  #    export ANSIBLE_LIBRARY="$out/share/ansible";
+  #    ${python}/bin/${python.executable} setup.py install --prefix="$out"
+  #  '';
+  #
+  #  postInstall = ''
+  #    wrapProgram "$out/bin/ansible" --set ANSIBLE_LIBRARY "$out/share/ansible";
+  #    wrapProgram "$out/bin/ansible-doc" --set ANSIBLE_LIBRARY "$out/share/ansible";
+  #    wrapProgram "$out/bin/ansible-galaxy" --set ANSIBLE_LIBRARY "$out/share/ansible";
+  #    wrapProgram "$out/bin/ansible-playbook" --set ANSIBLE_LIBRARY "$out/share/ansible";
+  #    wrapProgram "$out/bin/ansible-pull" --set ANSIBLE_LIBRARY "$out/share/ansible";
+  #  '';
+  #
+  #  doCheck = false;
+  #
+  #  meta = {
+  #    homepage = "https://pypi.python.org/pypi/ansible/";
+  #    description = "Radically simple IT automation";
+  #  };
+  #};
 
 
   anyjson = buildPythonPackage rec {
