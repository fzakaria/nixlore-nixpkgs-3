From: "Victor Payno" <vpayno.oss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waypaper: 2.8 -> 2.9
Date: Thu, 31 Dec 2026 18:29:05 +0000
Message-ID: <609915.patch.fb91e08cc764@nixpkgs.nixlore.dev>
In-Reply-To: <609915@nixpkgs.nixlore.dev>
References: <609915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609915/commits/fb91e08cc764a1fbcb949ac7b0917092f4d7d77d
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```text
waypaper> Successfully built waypaper-2.7-py3-none-any.whl
waypaper> Finished creating a wheel...
waypaper> Finished executing pypaBuildPhase
waypaper> Running phase: pythonRuntimeDepsCheckHook
waypaper> Executing pythonRuntimeDepsCheck
waypaper> Checking runtime dependencies for waypaper-2.7-py3-none-any.whl
waypaper> Finished executing pythonRuntimeDepsCheck
waypaper> Running phase: glibPreInstallPhase
waypaper> Running phase: glibPreInstallPhase
waypaper> Running phase: installPhase
waypaper> Executing pypaInstallPhase
waypaper> Successfully installed waypaper-2.7-py3-none-any.whl
waypaper> Finished executing pypaInstallPhase
waypaper> Running phase: pythonOutputDistPhase
waypaper> Executing pythonOutputDistPhase
waypaper> Finished executing pythonOutputDistPhase
waypaper> Running phase: gappsWrapperArgsHook
waypaper> Running phase: dropIconThemeCache
waypaper> Running phase: dropIconThemeCache
waypaper> Running phase: fixupPhase
waypaper> shrinking RPATHs of ELF executables and libraries in /nix/store/fn949khi1wbj9n6f47gxsky4azdjls6w-waypaper-2.8-dist
waypaper> checking for references to /build/ in /nix/store/fn949khi1wbj9n6f47gxsky4azdjls6w-waypaper-2.8-dist...
waypaper> patching script interpreter paths in /nix/store/fn949khi1wbj9n6f47gxsky4azdjls6w-waypaper-2.8-dist
waypaper> shrinking RPATHs of ELF executables and libraries in /nix/store/2cnv9bhh1r77825c8vx4rra4kiyfgy84-waypaper-2.8
waypaper> checking for references to /build/ in /nix/store/2cnv9bhh1r77825c8vx4rra4kiyfgy84-waypaper-2.8...
waypaper> gzipping man pages under /nix/store/2cnv9bhh1r77825c8vx4rra4kiyfgy84-waypaper-2.8/share/man/
waypaper> patching script interpreter paths in /nix/store/2cnv9bhh1r77825c8vx4rra4kiyfgy84-waypaper-2.8
waypaper> stripping (with command strip and flags -S -p) in /nix/store/2cnv9bhh1r77825c8vx4rra4kiyfgy84-waypaper-2.8/lib /nix/store/2cnv9bhh1r77825c8vx4rra4kiyfgy84-waypaper-2.8/bin
waypaper> Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
waypaper> wrapping `/nix/store/2cnv9bhh1r77825c8vx4rra4kiyfgy84-waypaper-2.8/bin/waypaper'...
waypaper> Executing pythonRemoveTestsDir
waypaper> Finished executing pythonRemoveTestsDir
waypaper> Running phase: pythonCatchConflictsPhase
waypaper> Running phase: pythonRemoveBinBytecodePhase
waypaper> Running phase: pythonImportsCheckPhase
waypaper> Executing pythonImportsCheckPhase
waypaper> Running phase: pythonMetadataCheckPhase
waypaper> Executing pythonMetadataCheckPhase
waypaper> The 'waypaper' derivation has version '2.8' but .dist-info/METADATA specifies version '2.7'.
```
---
 pkgs/by-name/wa/waypaper/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/waypaper/package.nix b/pkgs/by-name/wa/waypaper/package.nix
index 94fe078ea704..00532401584a 100644
--- a/pkgs/by-name/wa/waypaper/package.nix
+++ b/pkgs/by-name/wa/waypaper/package.nix
@@ -10,14 +10,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "waypaper";
-  version = "2.8";
+  version = "2.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "anufrievroman";
     repo = "waypaper";
-    rev = "17f60be4c6abc5ab9c5d4837d930015661ccdd3d";
-    hash = "sha256-HkWsffcK/FjXeyzp948xhvMbrdrBcGwkuTI9O16OWbo=";
+    tag = finalAttrs.version;
+    hash = "sha256-WrtbA1V+JBimr+VR0rOf/FFT6tzUXCvV8Ut8O1M2ElQ=";
   };
 
   nativeBuildInputs = [
