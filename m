From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] overcommit: let installed hooks find the library
Date: Fri, 18 Jan 2019 09:56:09 +0000
Message-ID: <54263.patch.2a98facd91f8@nixpkgs.nixlore.dev>
In-Reply-To: <54263@nixpkgs.nixlore.dev>
References: <54263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54263/commits/2a98facd91f8a57b2174c1040c76be53306baf0f
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patches overcommit to use the bundlerApp's GEM_HOME and GEM_PATH. This
means nothing has to be installed globally to use overcommit. A side
effect of this is that, if overcommit is installed globally, hooks will
continue to use the version of overcommit that generated them, and will
have to be regenerated to use a different version of overcommit. This
seems reasonable to me.
---
 .../git-and-tools/overcommit/default.nix      |  7 +++--
 .../ruby-modules/gem-config/default.nix       | 30 +++++++++++++++++++
 2 files changed, 34 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/version-management/git-and-tools/overcommit/default.nix b/pkgs/applications/version-management/git-and-tools/overcommit/default.nix
index eb1fcb5ab390..1989f4762d09 100644
--- a/pkgs/applications/version-management/git-and-tools/overcommit/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/overcommit/default.nix
@@ -1,10 +1,11 @@
-{ lib, bundlerEnv, ruby }:
+{ lib, bundlerApp }:
 
-bundlerEnv {
-  inherit ruby;
+bundlerApp {
   pname = "overcommit";
   gemdir = ./.;
 
+  exes = [ "overcommit" ];
+
   meta = with lib; {
     description = "A fully configurable and extendable Git hook manager";
     homepage = https://github.com/brigade/overcommit;
diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index 115739bd404d..758676216354 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -301,6 +301,36 @@ in
     '';
   };
 
+  overcommit = { gemName, version, ... }: {
+    # Overcommit installs Ruby scripts that require the overcommit gem
+    # when run. To accomodate this, we replace the scripts in the
+    # overcommit source's template directory with wrappers that set the
+    # appropriate RubyGems environment variables to allow the scripts to
+    # locate overcommit and its dependencies.
+    #
+    # Additionally, the overcommit scripts rely on the value of $0.
+    # In Ruby, $0 is the script being run, rather than the value of
+    # argv[0] given to the interpreter, so makeWrapper can't be used,
+    # even with --argv0. Instead, we have to use a custom wrapper,
+    # written in Ruby, that loads the code into the wrapper script,
+    # rather than execing into the wrapped hook as normal.
+    preFixup = ''
+      hooksDir="$GEM_HOME/gems/${gemName}-${version}/template-dir/hooks"
+      for hook in $(find "$hooksDir" -type f -executable); do
+          hidden="$(dirname "$hook")/.$(basename "$hook")-wrapped"
+          mv "$hook" "$hidden"
+          cat >"$hook" <<EOF
+      #! $(command -v ruby) --disable-gems
+      ENV["GEM_PATH"] = %q{$GEM_PATH}
+      ENV["GEM_HOME"] = %q{$GEM_HOME}
+      require "rubygems"
+      load %q{$hidden}
+      EOF
+          chmod +x "$hook"
+      done
+    '';
+  };
+
   ovirt-engine-sdk = attrs: {
     buildInputs = [ curl libxml2 ];
   };
