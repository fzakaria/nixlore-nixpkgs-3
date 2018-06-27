From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] haskell-modules/lib.nix: Add generateOptparseApplicativeCompletion[s]
Date: Wed, 27 Jun 2018 15:15:34 +0000
Message-ID: <42657.patch.7f67434128eb@nixpkgs.nixlore.dev>
In-Reply-To: <42657@nixpkgs.nixlore.dev>
References: <42657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42657/commits/7f67434128eb60ae0c48f2e003cbedee3a12e649
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The optparse-applicative library provides a uniform method of adding
completions to haskell programs. These functions capture that.

Other shells than bash are supported by the library, so if anyone is
interested, they could add it to the appendCompletion function.
---
 pkgs/development/haskell-modules/lib.nix | 36 ++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/pkgs/development/haskell-modules/lib.nix b/pkgs/development/haskell-modules/lib.nix
index fb1302f60ea5..b143f9499c92 100644
--- a/pkgs/development/haskell-modules/lib.nix
+++ b/pkgs/development/haskell-modules/lib.nix
@@ -187,6 +187,42 @@ rec {
 
   disableHardening = drv: flags: overrideCabal drv (drv: { hardeningDisable = flags; });
 
+  /* Register the bash completion scripts that are provided by
+   * optparse-applicative. The resulting package will have a
+   * share/bash-completion/completions/${command} file.
+   *
+   *   generateOptparseApplicativeCompletion command pkg
+   *
+   *     command: name of an executable
+   *         pkg: Haskell package that build the executable
+   */
+  generateOptparseApplicativeCompletion = command: pkg:
+    overrideCabal pkg (old: {
+      postInstall = old.postInstall or "" + ''
+        echo "installing bash completion script for ${command}"
+        mkdir -p $out/share/bash-completion/completions
+        $out/bin/${command} --bash-completion-script $out/bin/${command} \
+          >$out/share/bash-completion/completions/${command}
+        # Sanity check
+        grep -F ${command} <$out/share/bash-completion/completions/${command} >/dev/null || {
+          echo 'Could not find ${command} in completion script.'
+          exit 1
+        }
+      '';
+    });
+
+  /* Register the bash completion scripts that are provided by
+   * optparse-applicative. The resulting package will have
+   * share/bash-completion/completions/<command> files.
+   *
+   *   generateOptparseApplicativeCompletions commands pkg
+   *
+   *    commands: names of executables
+   *         pkg: Haskell package that builds the executables
+   */
+  generateOptparseApplicativeCompletions = commands: pkg:
+    pkgs.lib.foldr generateOptparseApplicativeCompletion pkg commands;
+
   /* Let Nix strip the binary files.
    * This removes debugging symbols.
    */
