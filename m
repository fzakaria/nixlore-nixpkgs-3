From: "4evy" <git@evy.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rex-terminfo: init at 1.0.1
Date: Thu, 03 Dec 2026 19:40:40 +0000
Message-ID: <597185.patch.536604a24b32@nixpkgs.nixlore.dev>
In-Reply-To: <597185@nixpkgs.nixlore.dev>
References: <597185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597185/commits/536604a24b323bc6cb7c50a1c85112d5bebc6c83
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: omp (openai-codex/gpt-6.2-astra)
---
 pkgs/by-name/re/rex-server/terminfo.nix | 40 +++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/re/rex-server/terminfo.nix

diff --git a/pkgs/by-name/re/rex-server/terminfo.nix b/pkgs/by-name/re/rex-server/terminfo.nix
new file mode 100644
index 000000000000..588f202bca4d
--- /dev/null
+++ b/pkgs/by-name/re/rex-server/terminfo.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  canExecute,
+  isDarwin,
+  tic,
+  bundle,
+}:
+''
+  mkdir rex-data
+  (
+    cd rex-data
+    db="$terminfo/share/terminfo"
+    tar -xzf ${bundle} rex/50-rex.conf ${if canExecute then "" else "rex/xterm-rex.bin"}
+    install -Dm644 rex/50-rex.conf "$sshConfig/share/rex/ssh_config.d/50-rex.conf"
+
+    ${
+      if canExecute then
+        ''
+          set -o pipefail
+          mkdir -p "$db"
+          "$out/bin/rex" terminfo show | ${tic} -x -o "$db" -
+        ''
+      else
+        ''
+          # Cross builds cannot run the target CLI; use its pinned release entry
+          install -Dm644 rex/xterm-rex.bin "$db/x/xterm-rex"
+          mkdir "$db/r"
+          ln -s ../x/xterm-rex "$db/r/rex"
+        ''
+    }
+    ${lib.optionalString isDarwin ''
+      # Apple's ncurses only reads hex paths; tic can emit letter paths
+      if [ -d "$db/x" ]; then
+        mkdir "$db/78" "$db/72"
+        ln -s ../x/xterm-rex "$db/78/xterm-rex"
+        ln -s ../r/rex "$db/72/rex"
+      fi
+    ''}
+  )
+''
