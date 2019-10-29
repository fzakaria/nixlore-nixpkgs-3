From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] commonmark -> org
Date: Tue, 29 Oct 2019 12:00:53 +0000
Message-ID: <72244.patch.40bf6e7a7f0c@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/40bf6e7a7f0c8325d7d3fef8626a0fd0d9060dbd
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/node.section.md  | 51 ---------------------
 doc/languages-frameworks/node.section.org | 55 +++++++++++++++++++++++
 2 files changed, 55 insertions(+), 51 deletions(-)
 delete mode 100644 doc/languages-frameworks/node.section.md
 create mode 100644 doc/languages-frameworks/node.section.org

diff --git a/doc/languages-frameworks/node.section.md b/doc/languages-frameworks/node.section.md
deleted file mode 100644
index 4dc95fc1dd98..000000000000
--- a/doc/languages-frameworks/node.section.md
+++ /dev/null
@@ -1,51 +0,0 @@
-Node.js
-=======
-The `pkgs/development/node-packages` folder contains a generated collection of
-[NPM packages](https://npmjs.com/) that can be installed with the Nix package
-manager.
-
-As a rule of thumb, the package set should only provide *end user* software
-packages, such as command-line utilities. Libraries should only be added to the
-package set if there is a non-NPM package that requires it.
-
-When it is desired to use NPM libraries in a development project, use the
-`node2nix` generator directly on the `package.json` configuration file of the
-project.
-
-The package set also provides support for multiple Node.js versions. The policy
-is that a new package should be added to the collection for the latest stable LTS
-release (which is currently 10.x), unless there is an explicit reason to support
-a different release.
-
-If your package uses native addons, you need to examine what kind of native
-build system it uses. Here are some examples:
-
-* `node-gyp`
-* `node-gyp-builder`
-* `node-pre-gyp`
-
-After you have identified the correct system, you need to override your package
-expression while adding in build system as a build input. For example, `dat`
-requires `node-gyp-build`, so we override its expression in `default-v10.nix`:
-
-```nix
-dat = nodePackages.dat.override (oldAttrs: {
-  buildInputs = oldAttrs.buildInputs ++ [ nodePackages.node-gyp-build ];
-});
-```
-
-To add a package from NPM to nixpkgs:
-
- 1. Modify `pkgs/development/node-packages/node-packages-v10.json` to add, update
-    or remove package entries. (Or `pkgs/development/node-packages/node-packages-v8.json`
-    for packages depending on Node.js 8.x)
- 2. Run the script: `(cd pkgs/development/node-packages && ./generate.sh)`.
- 3. Build your new package to test your changes:
-    `cd /path/to/nixpkgs && nix-build -A nodePackages.<new-or-updated-package>`.
-    To build against a specific Node.js version (e.g. 10.x):
-    `nix-build -A nodePackages_10_x.<new-or-updated-package>`
- 4. Add and commit all modified and generated files.
-
-For more information about the generation process, consult the
-[README.md](https://github.com/svanderburg/node2nix) file of the `node2nix`
-tool.
diff --git a/doc/languages-frameworks/node.section.org b/doc/languages-frameworks/node.section.org
new file mode 100644
index 000000000000..c12b565d3496
--- /dev/null
+++ b/doc/languages-frameworks/node.section.org
@@ -0,0 +1,55 @@
+* Node.js
+
+The =pkgs/development/node-packages= folder contains a generated
+collection of [[https://npmjs.com/][NPM packages]] that can be installed
+with the Nix package manager.
+
+As a rule of thumb, the package set should only provide /end user/
+software packages, such as command-line utilities. Libraries should only
+be added to the package set if there is a non-NPM package that requires
+it.
+
+When it is desired to use NPM libraries in a development project, use
+the =node2nix= generator directly on the =package.json= configuration
+file of the project.
+
+The package set also provides support for multiple Node.js versions. The
+policy is that a new package should be added to the collection for the
+latest stable LTS release (which is currently 10.x), unless there is an
+explicit reason to support a different release.
+
+If your package uses native addons, you need to examine what kind of
+native build system it uses. Here are some examples:
+
+- =node-gyp=
+- =node-gyp-builder=
+- =node-pre-gyp=
+
+After you have identified the correct system, you need to override your
+package expression while adding in build system as a build input. For
+example, =dat= requires =node-gyp-build=, so we override its expression
+in =default-v10.nix=:
+
+#+BEGIN_EXAMPLE
+  dat = nodePackages.dat.override (oldAttrs: {
+    buildInputs = oldAttrs.buildInputs ++ [ nodePackages.node-gyp-build ];
+  });
+#+END_EXAMPLE
+
+To add a package from NPM to nixpkgs:
+
+1. Modify =pkgs/development/node-packages/node-packages-v10.json= to
+   add, update or remove package entries. (Or
+   =pkgs/development/node-packages/node-packages-v8.json= for packages
+   depending on Node.js 8.x)
+2. Run the script:
+   =(cd pkgs/development/node-packages && ./generate.sh)=.
+3. Build your new package to test your changes:
+   =cd /path/to/nixpkgs && nix-build -A nodePackages.<new-or-updated-package>=.
+   To build against a specific Node.js version (e.g. 10.x):
+   =nix-build -A nodePackages_10_x.<new-or-updated-package>=
+4. Add and commit all modified and generated files.
+
+For more information about the generation process, consult the
+[[https://github.com/svanderburg/node2nix][README.md]] file of the
+=node2nix= tool.
