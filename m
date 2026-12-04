From: "Shahar \"Dawn\" Or" <mightyiampresence@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] devmode: remove in favor of conveyorbelt
Date: Fri, 04 Dec 2026 12:55:08 +0000
Message-ID: <597489.patch.aca5083ec205@nixpkgs.nixlore.dev>
In-Reply-To: <597489@nixpkgs.nixlore.dev>
References: <597489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597489/commits/aca5083ec205fe21621775932e758fc3151a9b47
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/devmode/README.md   |   6 --
 pkgs/by-name/de/devmode/package.nix | 109 ----------------------------
 pkgs/top-level/all-packages.nix     |   2 +
 3 files changed, 2 insertions(+), 115 deletions(-)
 delete mode 100644 pkgs/by-name/de/devmode/README.md
 delete mode 100644 pkgs/by-name/de/devmode/package.nix

diff --git a/pkgs/by-name/de/devmode/README.md b/pkgs/by-name/de/devmode/README.md
deleted file mode 100644
index cd3806e6677d..000000000000
--- a/pkgs/by-name/de/devmode/README.md
+++ /dev/null
@@ -1,6 +0,0 @@
-# `devmode`
-
-`devmode` is a daemon that:
-1. watches the manual's source for changes and when they occur — rebuilds
-2. HTTP serves the manual, injecting a script that triggers reload on changes
-3. opens the manual in the default browser
diff --git a/pkgs/by-name/de/devmode/package.nix b/pkgs/by-name/de/devmode/package.nix
deleted file mode 100644
index f0769853f27d..000000000000
--- a/pkgs/by-name/de/devmode/package.nix
+++ /dev/null
@@ -1,109 +0,0 @@
-{
-  live-server,
-  parallel,
-  watchexec,
-  writeShellApplication,
-  # arguments to `nix-build`, e.g. `"foo.nix -A bar"`
-  buildArgs ? "",
-  # what path to open a browser at
-  open ? "/index.html",
-}:
-let
-  error-page = writeShellApplication {
-    name = "error-page";
-    text = ''
-      rm -rf "''${serve:?}"
-      mkdir -p "$(dirname "''${error_page_absolute:?}")"
-
-      cat > "''${error_page_absolute:?}" << EOF
-      <!DOCTYPE html>
-      <html>
-      <head>
-        <style>
-          @media (prefers-color-scheme: dark) {
-            :root { filter: invert(100%); }
-          }
-        </style>
-      </head>
-      <body/><pre/>building...
-      EOF
-    '';
-  };
-
-  build-and-link = writeShellApplication {
-    name = "build-and-link";
-    runtimeInputs = [ error-page ];
-    text = ''
-      error-page
-
-      set +e
-      2>&1 nix-build --out-link "''${staging:?}" ${buildArgs} \
-        | tee -a "''${error_page_absolute:?}"
-      exit_status=$?
-      set -e
-
-      if [ $exit_status -eq 0 ]; then
-        rm -rf "''${serve:?}"
-        mv "''${staging:?}" "''${serve:?}"
-      fi
-    '';
-  };
-
-  # https://watchexec.github.io/
-  watcher = writeShellApplication {
-    name = "watcher";
-    runtimeInputs = [
-      watchexec
-      build-and-link
-    ];
-    text = ''
-      watchexec \
-        --shell=none \
-        --restart \
-        build-and-link
-    '';
-  };
-
-  # https://crates.io/crates/live-server
-  server = writeShellApplication {
-    name = "server";
-    runtimeInputs = [ live-server ];
-    text = ''
-      live-server \
-        --host=127.0.0.1 \
-        --open=${open} \
-        "''${serve:?}"
-    '';
-  };
-in
-writeShellApplication {
-  name = "devmode";
-  runtimeInputs = [
-    parallel
-    watcher
-    server
-    error-page
-  ];
-  text = ''
-    function handle_exit {
-      rm -rf "$tmpdir"
-    }
-
-    tmpdir="$(mktemp -d)"
-    trap handle_exit EXIT
-
-    export serve="$tmpdir/serve"
-    export staging="$tmpdir/staging"
-    export error_page_absolute="$serve/${open}"
-
-    error-page
-
-    parallel \
-      --will-cite \
-      --line-buffer \
-      --tagstr '{/}' \
-      ::: \
-      watcher \
-      server
-  '';
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2513ea78bce9..7598b8bb8f0a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -365,6 +365,8 @@ with pkgs;
 
   diffPlugins = (callPackage ../build-support/plugins.nix { }).diffPlugins;
 
+  devmode = throw "devmode has been replaced with conveyorbelt";
+
   devShellTools = callPackage ../build-support/dev-shell-tools { };
 
   dockerTools = callPackage ../build-support/docker {
