From: "yvt" <yvt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fixing ue4 package
Date: Sun, 25 Apr 2021 14:20:29 +0000
Message-ID: <17162.c826332594@nixpkgs.nixlore.dev>
In-Reply-To: <17162@nixpkgs.nixlore.dev>
References: <17162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17162#issuecomment-826332594
X-GitHub-Login: yvt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've managed to launch `UE4Editor` after tinkering with @3noch's work for a few days. I still see some errors related to the absence of `/bin/bash`.

 - I used `hardeningDisable = [ "fortify" ];` to resolve the problem related to `_FORTIFY_SOURCE`. Though I think suppressing `-Werror` is a better solution.

 - UE4's build tool actually passes `-nodefaultlibs` to the compiler. However, some third-party library modules, in particular `libfbxsdk.so`, are built against `libstdc++` (see `Engine/Source/ThirdParty/FBX/FBX.Build.cs`) and as such declare `stdc++` as their system library dependency. `UE4Editor` links to such modules and consequently inherits their system library dependencies (this isn't really necessary for `.so`s, I think?), which leads to the "duplicate symbols" error. I've filtered out such dependencies by the following patch, which might not be the best approach:

```diff
--- a/Engine/Source/Programs/UnrealBuildTool/Platform/Linux/LinuxToolChain.cs
+++ b/Engine/Source/Programs/UnrealBuildTool/Platform/Linux/LinuxToolChain.cs
@@ -1827,6 +1827,11 @@
 			{
 				if (String.IsNullOrEmpty(Path.GetDirectoryName(AdditionalLibrary)))
 				{
+					if (AdditionalLibrary == "stdc++")
+					{
+						continue;
+					}
+
 					// library was passed just like "jemalloc", turn it into -ljemalloc
 					ExternalLibraries += string.Format(" -l{0}", AdditionalLibrary);
 				}
```

 - (Another option would be to use the system-default `libstdc++`  by passing `UE4_LINUX_USE_LIBCXX=0`. This requires compiling third-party libraries by ourselves (the provided binaries are built against `libc++`), which turned out to be harder than I thought.)

 - Since `libfbxsdk` is linked against `libstdc++.so.6`, it needs to be brought into `LD_LIBRARY_PATH`.

 - `UnrealEngine-4.26.1-release/Engine/Source/ThirdParty/Intel/ISPC/bin/Linux/ispc` needs to be `patchelf`-ed in `configurePhase`.
