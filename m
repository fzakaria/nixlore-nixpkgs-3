From: "Fede Barcelona" <fede_rico_94@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sysdig-cli-scanner: pass --dbpath after the mcp subcommand
Date: Wed, 16 Dec 2026 09:25:02 +0000
Message-ID: <603120.patch.5f246494ac94@nixpkgs.nixlore.dev>
In-Reply-To: <603120@nixpkgs.nixlore.dev>
References: <603120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603120/commits/5f246494ac94c1498a266a3d7b6f495b51310707
X-GitHub-Login: tembleking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/sysdig-cli-scanner/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/sy/sysdig-cli-scanner/package.nix b/pkgs/by-name/sy/sysdig-cli-scanner/package.nix
index 28c92d50722a..5a22fe83bcd4 100644
--- a/pkgs/by-name/sy/sysdig-cli-scanner/package.nix
+++ b/pkgs/by-name/sy/sysdig-cli-scanner/package.nix
@@ -17,6 +17,13 @@ let
       fi
     done
 
+    # Subcommands such as `mcp` must be the first argument, so --dbpath goes after them
+    if [ "''${1:-}" = "mcp" ]; then
+      shift
+      exec @out@/libexec/sysdig-cli-scanner-unwrapped mcp \
+        --dbpath="$HOME/.cache/sysdig-cli-scanner/" "$@"
+    fi
+
     # --dbpath argument is needed for vulnerability scanning mode, otherwise it tries to download
     # the vulnerability database in the same path as the binary, which is read-only in the case of the
     # nix store
