From: "Rok Garbas" <rok@garbas.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] init of rework
Date: Wed, 12 Dec 2018 19:59:45 +0000
Message-ID: <51921.patch.e557e17be99a@nixpkgs.nixlore.dev>
In-Reply-To: <51921@nixpkgs.nixlore.dev>
References: <51921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51921/commits/e557e17be99ad1512839ce7c74502d17fe3dcb31
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/EXTENSIONS        |   1 +
 pkgs/misc/vscode-extensions/default.nix       |  31 +++---
 pkgs/misc/vscode-extensions/extentions        |  23 ++++
 pkgs/misc/vscode-extensions/generated.nix     | 100 ++++++++++++++++++
 pkgs/misc/vscode-extensions/nix/default.nix   |  22 ----
 pkgs/misc/vscode-extensions/overrides.nix     |  12 +++
 .../pull-request-github/default.nix           |  23 ----
 .../theme-onelight/default.nix                |  23 ----
 pkgs/misc/vscode-extensions/update.py         |  77 ++++++++++++++
 .../update_installed_exts.sh                  |  29 +++--
 pkgs/misc/vscode-extensions/vim/default.nix   |  23 ----
 .../vscode-extensions/wakatime/default.nix    |  30 ------
 12 files changed, 245 insertions(+), 149 deletions(-)
 create mode 100644 pkgs/misc/vscode-extensions/EXTENSIONS
 create mode 100644 pkgs/misc/vscode-extensions/extentions
 create mode 100644 pkgs/misc/vscode-extensions/generated.nix
 delete mode 100644 pkgs/misc/vscode-extensions/nix/default.nix
 create mode 100644 pkgs/misc/vscode-extensions/overrides.nix
 delete mode 100644 pkgs/misc/vscode-extensions/pull-request-github/default.nix
 delete mode 100644 pkgs/misc/vscode-extensions/theme-onelight/default.nix
 create mode 100644 pkgs/misc/vscode-extensions/update.py
 delete mode 100644 pkgs/misc/vscode-extensions/vim/default.nix
 delete mode 100644 pkgs/misc/vscode-extensions/wakatime/default.nix

diff --git a/pkgs/misc/vscode-extensions/EXTENSIONS b/pkgs/misc/vscode-extensions/EXTENSIONS
new file mode 100644
index 000000000000..a999a0c21121
--- /dev/null
+++ b/pkgs/misc/vscode-extensions/EXTENSIONS
@@ -0,0 +1 @@
+line
diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index ec4bb2ee5e93..17b0228c20f5 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -1,21 +1,14 @@
-{ stdenv, callPackage, vscode-utils }:
+{ pkgs
+, overrides ? self: super: { }
+}:
+
+# add extention to ./extentions file
+# and then run 
+#   $ cat extentions | ./update_installed_exts.sh > generated.nix
 
 let
-  inherit (vscode-utils) buildVscodeMarketplaceExtension;
-in
-#
-# Unless there is a good reason not to, we attempt to use the same name as the
-# extension's unique identifier (the name the extension gets when installed
-# from vscode under `~/.vscode`) and found on the marketplace extension page.
-# So an extension's attribute name should be of the form:
-# "${mktplcRef.publisher}.${mktplcRef.name}".
-#
-rec {
-  WakaTime.vscode-wakatime = callPackage ./wakatime {};
-  akamud.vscode-theme-onelight = callPackage ./theme-onelight {};
-  bbenoist.Nix = callPackage ./nix {};
-  github.vscode-pull-request-github = callPackage ./pull-request-github {};
-  ms-python.python = callPackage ./python {};
-  ms-vscode.cpptools = callPackage ./cpptools {};
-  vscodevim.vim = callPackage ./vim {};
-}
+  inherit (pkgs.lib) fix fold extends;
+  generated = import ./generated.nix { inherit pkgs; };
+  overrides' = import ./overrides.nix { inherit pkgs; };
+in (fix (extends overrides (extends overrides' generated)))
+
diff --git a/pkgs/misc/vscode-extensions/extentions b/pkgs/misc/vscode-extensions/extentions
new file mode 100644
index 000000000000..8d83897cac6f
--- /dev/null
+++ b/pkgs/misc/vscode-extensions/extentions
@@ -0,0 +1,23 @@
+Atishay-Jain.All-Autocomplete
+Dart-Code.dart-code
+Equinusocio.vsc-material-theme
+GitHub.vscode-pull-request-github
+PeterJausovec.vscode-docker
+Shan.code-settings-sync
+WakaTime.vscode-wakatime
+akamud.vscode-theme-onelight
+alefragnani.project-manager
+bbenoist.Nix
+dbaeumer.vscode-eslint
+eamodio.gitlens
+eg2.tslint
+esbenp.prettier-vscode
+formulahendry.auto-close-tag
+ms-python.python
+ms-vscode.Go
+ms-vscode.cpptools
+redhat.java
+robertohuertasm.vscode-icons
+rust-lang.rust
+vscodevim.vim
+zhuangtongfa.Material-theme
diff --git a/pkgs/misc/vscode-extensions/generated.nix b/pkgs/misc/vscode-extensions/generated.nix
new file mode 100644
index 000000000000..990fbb9b22c5
--- /dev/null
+++ b/pkgs/misc/vscode-extensions/generated.nix
@@ -0,0 +1,100 @@
+{ pkgs }:
+
+self: {
+  WakaTime.vscode-wakatime = pkgs.vscode-utils.buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      name = "vscode-wakatime";
+      publisher = "WakaTime";
+      version = "1.2.4";
+      sha256 = "0qghn4kakv0jrjcl65p1v5r6j7608269zyhh75b15p12mdvi21vb";
+    };
+  };
+  akamud.vscode-theme-onelight = pkgs.vscode-utils.buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      name = "vscode-theme-onelight";
+      publisher = "akamud";
+      version = "2.1.0";
+      sha256 = "1dx08r35bxvmas1ai02v9r25hxadmvm1fh50grq2r4fzqxjgxkqn";
+    };
+  };
+  bbenoist.Nix = pkgs.vscode-utils.buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      name = "Nix";
+      publisher = "bbenoist";
+      version = "1.0.1";
+      sha256 = "0zd0n9f5z1f0ckzfjr38xw2zzmcxg1gjrava7yahg5cvdcw6l35b";
+    };
+  };
+  GitHub.vscode-pull-request-github = pkgs.vscode-utils.buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      name = "vscode-pull-request-github";
+      publisher = "GitHub";
+      version = "0.3.1";
+      sha256 = "16d8lkq0jyv4n9cysrmzlfi32bdy96dx3qsq4w971yr3r9xhqhzx";
+    };
+  };
+  ms-python.python = pkgs.vscode-utils.buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      name = "python";
+      publisher = "ms-python";
+      version = "2018.11.0";
+      sha256 = "0z9ca14qzy6zw0cfir7hdnhin01c1wsr6lbb2xp6rpq06vh7nivl";
+    };
+  };
+  ms-vscode.cpptools = pkgs.vscode-utils.buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      name = "cpptools";
+      publisher = "ms-vscode";
+      version = "0.20.1";
+      sha256 = "1gmnkrn26n57vx2nm5hhalkkl2irak38m2lklgja0bi10jb6y08l";
+    };
+  };
+  vscodevim.vim = pkgs.vscode-utils.buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      name = "vim";
+      publisher = "vscodevim";
+      version = "0.16.14";
+      sha256 = "0b8d3sj3754l3bwcb5cdn2z4z0nv6vj2vvaiyhrjhrc978zw7mby";
+    };
+  };
+  Atishay-Jain.All-Autocomplete = pkgs.vscode-utils.buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      name = "All-Autocomplete";
+      publisher = "Atishay-Jain";
+      version = "0.0.18";
+      sha256 = "03nsx8hvid1pqvya1xjfmz4p0yj243a8xx9l7yvjz9y72c75qlzc";
+    };
+  };
+  eamodio.gitlens = pkgs.vscode-utils.buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      name = "gitlens";
+      publisher = "eamodio";
+      version = "9.1.0";
+      sha256 = "0a6iqnqmig0s4d107vzwygybndd9hq99kk6mykc88c8qgwf0zdrr";
+    };
+  };
+  robertohuertasm.vscode-icons = pkgs.vscode-utils.buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      name = "vscode-icons";
+      publisher = "robertohuertasm";
+      version = "7.28.0";
+      sha256 = "13w5v47rka839zicsg48cybpyvvfzvsqc6kd1h25w84p5s8lgiir";
+    };
+  };
+  redhat.java = pkgs.vscode-utils.buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      name = "java";
+      publisher = "redhat";
+      version = "0.35.0";
+      sha256 = "1dszdzs52x8ihf7x64nv6xb74q6gq6pc10mxhrzdh4vhdrb1rspw";
+    };
+  };
+  zhuangtongfa.Material-theme = pkgs.vscode-utils.buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      name = "Material-theme";
+      publisher = "zhuangtongfa";
+      version = "2.17.8";
+      sha256 = "1clnvyd6cyc7a3d14d0r4ni39ddw91ikq5fwszwg823pkvhxrryg";
+    };
+  };
+}
\ No newline at end of file
diff --git a/pkgs/misc/vscode-extensions/nix/default.nix b/pkgs/misc/vscode-extensions/nix/default.nix
deleted file mode 100644
index 98bd3a666a03..000000000000
--- a/pkgs/misc/vscode-extensions/nix/default.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{ stdenv, vscode-utils }:
-
-let
-  inherit (vscode-utils) buildVscodeMarketplaceExtension;
-in
-  buildVscodeMarketplaceExtension {
-    mktplcRef = {
-        name = "Nix";
-        publisher = "bbenoist";
-        version = "1.0.1";
-        sha256 = "0zd0n9f5z1f0ckzfjr38xw2zzmcxg1gjrava7yahg5cvdcw6l35b";
-    };
-    meta = with stdenv.lib; {
-      description = ''
-        Nix language support for Visual Studio Code.
-      '';
-      license = licenses.mit;
-      maintainers = with maintainers; [
-        garbas
-      ];
-    };
-  }
diff --git a/pkgs/misc/vscode-extensions/overrides.nix b/pkgs/misc/vscode-extensions/overrides.nix
new file mode 100644
index 000000000000..3220a30b2fbf
--- /dev/null
+++ b/pkgs/misc/vscode-extensions/overrides.nix
@@ -0,0 +1,12 @@
+{ pkgs }:
+
+self: super: {
+
+  WakaTime.vscode-wakatime = pkgs.lib.overrideDerivation super.WakaTime.vscode-wakatime (old: {
+    postPatch = ''
+      mkdir -p out/wakatime-master
+      cp -rt out/wakatime-master --no-preserve=all ${pkgs.wakatime}/lib/python*/site-packages/wakatime
+    '';
+  });
+
+}
diff --git a/pkgs/misc/vscode-extensions/pull-request-github/default.nix b/pkgs/misc/vscode-extensions/pull-request-github/default.nix
deleted file mode 100644
index 906731c9a3c2..000000000000
--- a/pkgs/misc/vscode-extensions/pull-request-github/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ stdenv, vscode-utils }:
-
-let
-  inherit (vscode-utils) buildVscodeMarketplaceExtension;
-in
-  buildVscodeMarketplaceExtension {
-    mktplcRef = {
-      name = "vscode-pull-request-github";
-      publisher = "github";
-      version = "0.3.1";
-      sha256 = "16d8lkq0jyv4n9cysrmzlfi32bdy96dx3qsq4w971yr3r9xhqhzx";
-    };
-
-    meta = with stdenv.lib; {
-      description = ''
-        Pull Request Provider for GitHub
-      '';
-      license = licenses.mit;
-      maintainers = with maintainers; [
-        garbas
-      ];
-    };
-  }
diff --git a/pkgs/misc/vscode-extensions/theme-onelight/default.nix b/pkgs/misc/vscode-extensions/theme-onelight/default.nix
deleted file mode 100644
index f2465cbdfe95..000000000000
--- a/pkgs/misc/vscode-extensions/theme-onelight/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ stdenv, vscode-utils }:
-
-let
-  inherit (vscode-utils) buildVscodeMarketplaceExtension;
-in
-  buildVscodeMarketplaceExtension {
-    mktplcRef = {
-      name = "vscode-theme-onelight";
-      publisher = "akamud";
-      version = "2.1.0";
-      sha256 = "1dx08r35bxvmas1ai02v9r25hxadmvm1fh50grq2r4fzqxjgxkqn";
-    };
-
-    meta = with stdenv.lib; {
-      description = ''
-        VSCode Theme based on Atom's One Light theme.
-      '';
-      license = licenses.mit;
-      maintainers = with maintainers; [
-        garbas
-      ];
-    };
-  }
diff --git a/pkgs/misc/vscode-extensions/update.py b/pkgs/misc/vscode-extensions/update.py
new file mode 100644
index 000000000000..1fa0d3bd48dd
--- /dev/null
+++ b/pkgs/misc/vscode-extensions/update.py
@@ -0,0 +1,77 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -p python37Packages.click python37Packages.aiohttp nix -i python3
+
+import asyncio
+import pathlib
+
+import click
+
+
+ROOT = pathlib.Path(__file__).parent
+GET_EXTENSIONS = """(with import <localpkgs> {};
+let
+  hasChecksum = value: lib.isAttrs value && lib.hasAttrByPath ["src" "outputHash"] value;
+  getChecksum = name: value:
+    if hasChecksum value then {
+      submodules = value.src.fetchSubmodules or false;
+      sha256 = value.src.outputHash;
+      rev = value.src.rev;
+    } else null;
+  checksums = lib.mapAttrs getChecksum vscode-extensions;
+in lib.filterAttrs (n: v: v != null) checksums)"""
+
+
+class Extension:
+    def __init__(self,
+                 ):
+
+def coroutine(f):
+    '''A generic function to create a main asyncio loop
+    '''
+    coroutine_f = asyncio.coroutine(f)
+
+    @functools.wraps(coroutine_f)
+    def wrapper(*args, **kwargs):
+        loop = asyncio.get_event_loop()
+        return loop.run_until_complete(coroutine_f(*args, **kwargs))
+
+    return wrapper
+
+
+class CleanEnvironment(object):
+    def __enter__(self) -> None:
+        self.old_environ = os.environ.copy()
+        local_pkgs = str(ROOT.joinpath("../../.."))
+        os.environ["NIX_PATH"] = f"localpkgs={local_pkgs}"
+        self.empty_config = NamedTemporaryFile()
+        self.empty_config.write(b"{}")
+        self.empty_config.flush()
+        os.environ["NIXPKGS_CONFIG"] = self.empty_config.name
+
+    def __exit__(self, exc_type: Any, exc_value: Any, traceback: Any) -> None:
+        os.environ.update(self.old_environ)
+        self.empty_config.close()
+
+
+def get_current_extensions(): -> List[Extension]:
+    with CleanEnvironment():
+        out = subprocess.check_output(["nix", "eval", "--json", GET_EXTENSIONS])
+    data = json.loads(out)
+    extensions = []
+    for name, attr in data.items():
+        extension = Plugin(name, attr["rev"], attr["submodules"], attr["sha256"])
+        extensions.append(extension)
+    return extensions
+
+
+@click.command()
+@coroutine
+def cmd():
+    extensions = get_current_extensions()
+    click.echo(extensions)
+
+
+
+if __name__ == "__main__":
+    cmd()
+
diff --git a/pkgs/misc/vscode-extensions/update_installed_exts.sh b/pkgs/misc/vscode-extensions/update_installed_exts.sh
index fdbc14fb2642..d67afad40be3 100755
--- a/pkgs/misc/vscode-extensions/update_installed_exts.sh
+++ b/pkgs/misc/vscode-extensions/update_installed_exts.sh
@@ -35,12 +35,14 @@ function get_vsixpkg() {
     # I don't like 'rm -Rf' lurking in my scripts but this seems appropriate
 
     cat <<-EOF
-  {
-    name = "$2";
-    publisher = "$1";
-    version = "$VER";
-    sha256 = "$SHA";
-  }
+  $1.$2 = pkgs.vscode-utils.buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      name = "$2";
+      publisher = "$1";
+      version = "$VER";
+      sha256 = "$SHA";
+    };
+  };
 EOF
 }
 
@@ -60,10 +62,19 @@ fi
 trap clean_up SIGINT
 
 # Begin the printing of the nix expression that will house the list of extensions.
-printf '{ extensions = [\n'
+printf '{ pkgs }:\n\nself: {\n'
 
 # Note that we are only looking to update extensions that are already installed.
-for i in $($CODE --list-extensions)
+EXTENSIONS=""
+if [ -p /dev/stdin ]; then
+    while IFS= read line; do
+        EXTENSIONS="$EXTENSIONS $line"
+    done
+else
+    EXTENSIONS=$($CODE --list-extensions)
+fi
+
+for i in $EXTENSIONS
 do
     OWNER=$(echo "$i" | cut -d. -f1)
     EXT=$(echo "$i" | cut -d. -f2)
@@ -71,4 +82,4 @@ do
     get_vsixpkg "$OWNER" "$EXT"
 done
 # Close off the nix expression.
-printf '];\n}'
+printf '}'
diff --git a/pkgs/misc/vscode-extensions/vim/default.nix b/pkgs/misc/vscode-extensions/vim/default.nix
deleted file mode 100644
index e0bf11396c99..000000000000
--- a/pkgs/misc/vscode-extensions/vim/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ stdenv, vscode-utils }:
-
-let
-  inherit (vscode-utils) buildVscodeMarketplaceExtension;
-in
-  buildVscodeMarketplaceExtension {
-    mktplcRef = {
-      name = "vim";
-      publisher = "vscodevim";
-      version = "0.16.14";
-      sha256 = "0b8d3sj3754l3bwcb5cdn2z4z0nv6vj2vvaiyhrjhrc978zw7mby";
-    };
-
-    meta = with stdenv.lib; {
-      description = ''
-        Vim emulation for Visual Studio Code
-      '';
-      license = licenses.mit;
-      maintainers = with maintainers; [
-        garbas
-      ];
-    };
-  }
diff --git a/pkgs/misc/vscode-extensions/wakatime/default.nix b/pkgs/misc/vscode-extensions/wakatime/default.nix
deleted file mode 100644
index 48e7c9268ee6..000000000000
--- a/pkgs/misc/vscode-extensions/wakatime/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ stdenv, wakatime, vscode-utils }:
-
-let
-  inherit (vscode-utils) buildVscodeMarketplaceExtension;
-in
-  buildVscodeMarketplaceExtension {
-    mktplcRef = {
-      name = "vscode-wakatime";
-      publisher = "WakaTime";
-      version = "1.2.4";
-      sha256 = "0qghn4kakv0jrjcl65p1v5r6j7608269zyhh75b15p12mdvi21vb";
-    };
-
-    postPatch = ''
-      mkdir -p out/wakatime-master
-
-      cp -rt out/wakatime-master --no-preserve=all ${wakatime}/lib/python*/site-packages/wakatime
-    '';
-
-    meta = with stdenv.lib; {
-      description = ''
-        Visual Studio Code plugin for automatic time tracking and metrics generated
-        from your programming activity
-      '';
-      license = licenses.bsd3;
-      maintainers = with maintainers; [
-        eadwu
-      ];
-    };
-  }
