From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] renode: add python3 to the renode-test wrapper PATH
Date: Sat, 02 Jan 2027 14:10:28 +0000
Message-ID: <610635.patch.9376956fd829@nixpkgs.nixlore.dev>
In-Reply-To: <610635@nixpkgs.nixlore.dev>
References: <610635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610635/commits/9376956fd829a477fdc832a0a1b328ce751ef679
X-GitHub-Login: imcvampire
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
