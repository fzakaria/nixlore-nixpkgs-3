From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renode: add python3 to the renode-test wrapper PATH
Date: Thu, 31 Dec 2026 11:41:37 +0000
Message-ID: <609795.patch.9376956fd829@nixpkgs.nixlore.dev>
In-Reply-To: <609795@nixpkgs.nixlore.dev>
References: <609795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609795/commits/9376956fd829a477fdc832a0a1b328ce751ef679
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

renode-test runs tests/run_tests.py with `python3` from PATH. The wrapper
only set PYTHONPATH, so renode-test failed with "python3: command not
found" when python3 was not installed in the user environment.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/re/renode/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/renode/package.nix b/pkgs/by-name/re/renode/package.nix
index 3297c2162b10..dac4ebf8dfeb 100644
--- a/pkgs/by-name/re/renode/package.nix
+++ b/pkgs/by-name/re/renode/package.nix
@@ -208,7 +208,12 @@ buildDotnetModule (finalAttrs: {
     mv * .renode-root $out/lib/renode
 
     makeWrapper "$out/lib/renode/renode-test" "$out/bin/renode-test" \
-      --prefix PATH : "$out/lib/renode:${lib.makeBinPath [ dotnet-runtime ]}" \
+      --prefix PATH : "$out/lib/renode:${
+        lib.makeBinPath [
+          dotnet-runtime
+          python313Packages.python
+        ]
+      }" \
       --prefix GIO_EXTRA_MODULES : "${lib.getLib dconf}/lib/gio/modules" \
       --suffix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ gtk3-x11 ]}" \
       --prefix PYTHONPATH : "${pythonLibs}" \
