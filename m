From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ilspycmd: fix version scripts and enable tests
Date: Tue, 01 Dec 2026 15:19:30 +0000
Message-ID: <596145.patch.070a4a16538c@nixpkgs.nixlore.dev>
In-Reply-To: <596145@nixpkgs.nixlore.dev>
References: <596145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596145/commits/070a4a16538c3f9d179a96c05faaf787b62732a4
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201151930.erSYjnw9mz53RWjaizX2tFVpFJvUn-SO5y3YxdVNo2c@z>

---
 pkgs/by-name/il/ilspycmd/package.nix | 37 +++++++++++++++++++++-------
 1 file changed, 28 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/il/ilspycmd/package.nix b/pkgs/by-name/il/ilspycmd/package.nix
index f5964badfa00..b443c54652ed 100644
--- a/pkgs/by-name/il/ilspycmd/package.nix
+++ b/pkgs/by-name/il/ilspycmd/package.nix
@@ -7,6 +7,7 @@
   powershell,
   darwin,
   glibcLocales,
+  gitMinimal,
 }:
 buildDotnetModule.override
   {
@@ -23,15 +24,35 @@ buildDotnetModule.override
       owner = "icsharpcode";
       repo = "ILSpy";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-0QxVGaWfAfArHHqW8zmPAFHu7X3MmHVLEgDwqF4KS9w=";
-      # this isn't deterministic: https://github.com/NixOS/nixpkgs/issues/8567
-      # figure out a way to do this using https://github.com/NixOS/nixpkgs/pull/465497
-      # required for full version to be set properly
-      # leaveDotGit = true;
-      # deepClone = true;
+      hash = "sha256-NM07ChDUnMZI3xHD2qD+/oqYLtsK5waUmT8BAVwhQYg=";
+      deepClone = true;
+      leaveDotGit = false;
+
+      postCheckout = ''
+        git -C "$out" rev-parse HEAD^{commit} > "$out/.githead"
+
+        baseCommit="$(grep '$baseCommit = ' "$out/BuildTools/update-assemblyinfo.ps1" | cut -d' ' -f3 | tr -d '";')"
+        git -C "$out" rev-list --count "$baseCommit..HEAD" 2>&1 > "$out/.gitrevcount"
+
+        cp "$out/.git/config" "$out/.gitconfig"
+      '';
     };
 
+    postPatch = ''
+      # trick git into thinking there's a repo
+      # and populate .git with the minimal necessary
+      # info to make the version scripts happy
+      mkdir -p .git/{objects,refs/heads}
+      cp .githead .git/refs/heads/master
+      mv .gitconfig .git/config
+      echo "ref: refs/heads/master" > .git/HEAD
+
+      sed -i 's/git rev-parse HEAD^{commit}/cat .githead/' ICSharpCode.Decompiler/ICSharpCode.Decompiler.csproj
+      sed -i 's/git rev-list --count "$baseCommit..HEAD" 2>&1/cat .gitrevcount/' BuildTools/update-assemblyinfo.ps1
+    '';
+
     nativeBuildInputs = [
+      gitMinimal
       powershell
     ]
     ++ lib.optionals stdenvNoCC.hostPlatform.isDarwin [
@@ -77,9 +98,7 @@ buildDotnetModule.override
           -e 's|-maxcpucount:"\$maxCpuFlag"||')"
     '';
 
-    # due to the comments above in fetchFromGitHub, tests are now broken
-    # reenable them when that's fixed
-    # doCheck = true;
+    doCheck = true;
 
     meta = {
       description = "Tool for decompiling .NET assemblies and generating portable PDBs";
