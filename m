From: "akamaus" <akamaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fixing ue4 package
Date: Fri, 14 May 2021 16:35:10 +0000
Message-ID: <17162.c841357737@nixpkgs.nixlore.dev>
In-Reply-To: <17162@nixpkgs.nixlore.dev>
References: <17162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17162#issuecomment-841357737
X-GitHub-Login: akamaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got a bunch of link errors during building https://github.com/yvt/nixpkgs/commit/8275cb1118a400a430679bfab23371084e8d6926 with nixpkgs:
```
[2404/2782] Link (lld) libUE4Editor-ControlRigEditor.so
[2405/2782] Link (lld) libUE4Editor-DatasmithImporter.so
[2406/2782] Link (lld) libUE4Editor-USDExporter.so
[2407/2782] Link (lld) libUE4Editor-USDImporter.so
[2408/2782] Relink libUE4Editor-MovieSceneTools.so
[2409/2782] Link (lld) libUE4Editor-USDStageEditor.so
[2410/2782] Relink libUE4Editor-Landscape.so
[2411/2782] Relink libUE4Editor-Kismet.so
[2412/2782] Link (lld) UE4Editor
[2413/2782] Link (lld) libUE4Editor-ApexDestructionEditor.so
ld.lld: error: /build/UnrealEngine-4.26.2-release/Engine/Binaries/Linux/libUE4Editor-UnrealEd.so: undefined reference to ALandscape::HasAllComponent()
ld.lld: error: /build/UnrealEngine-4.26.2-release/Engine/Binaries/Linux/libUE4Editor-UnrealEd.so: undefined reference to ALandscape::GetPrivateStaticClass()
ld.lld: error: /build/UnrealEngine-4.26.2-release/Engine/Binaries/Linux/libUE4Editor-UnrealEd.so: undefined reference to UWidgetTree::GetPrivateStaticClass()
ld.lld: error: /build/UnrealEngine-4.26.2-release/Engine/Binaries/Linux/libUE4Editor-UnrealEd.so: undefined reference to UAnimationGraph::GetPrivateStaticClass()
ld.lld: error: /build/UnrealEngine-4.26.2-release/Engine/Binaries/Linux/libUE4Editor-UnrealEd.so: undefined reference to DirectoryWatcher::FFileCache::WriteCache()
ld.lld: error: /build/UnrealEngine-4.26.2-release/Engine/Binaries/Linux/libUE4Editor-UnrealEd.so: undefined reference to DirectoryWatcher::FFileCache::IgnoreNewFile(FString const&)
ld.lld: error: /build/UnrealEngine-4.26.2-release/Engine/Binaries/Linux/libUE4Editor-UnrealEd.so: undefined reference to DirectoryWatcher::FFileCache::IgnoreMovedFile(FString const&, FString const&)
ld.lld: error: /build/UnrealEngine-4.26.2-release/Engine/Binaries/Linux/libUE4Editor-UnrealEd.so: undefined reference to DirectoryWatcher::FFileCache::IgnoreDeletedFile(FString const&)
ld.lld: error: /build/UnrealEngine-4.26.2-release/Engine/Binaries/Linux/libUE4Editor-UnrealEd.so: undefined reference to DirectoryWatcher::FFileCache::CompleteTransaction(DirectoryWatcher::FUpdateCacheTransaction&&)
ld.lld: error: /build/UnrealEngine-4.26.2-release/Engine/Binaries/Linux/libUE4Editor-UnrealEd.so: undefined reference to DirectoryWatcher::FFileCache::GetOutstandingChanges()
ld.lld: error: /build/UnrealEngine-4.26.2-release/Engine/Binaries/Linux/libUE4Editor-UnrealEd.so: undefined reference to DirectoryWatcher::FFileCache::IgnoreFileModification(FString const&)
ld.lld: error: /build/UnrealEngine-4.26.2-release/Engine/Binaries/Linux/libUE4Editor-UnrealEd.so: undefined reference to DirectoryWatcher::FFileCache::FilterOutstandingChanges(TFunctionRef<bool (DirectoryWatcher::FUpdateCacheTransaction const&, FDateTime const&)>)
...
[2778/2782] Link (lld) libUE4Editor-Advertising.so
[2779/2782] Link (lld) libUE4Editor-BlankPlugin.so
[2780/2782] Copy libtbb.so.2
[2781/2782] Link (lld) libUE4Editor-NiagaraEditorWidgets.so
make: *** [Makefile:1008: UE4Editor] Error 6
builder for '/nix/store/r7cnkb1bxr0qzqlqbzslacli8fw24zli-ue4-4.26.2.drv' failed with exit code 2
error: build of '/nix/store/r7cnkb1bxr0qzqlqbzslacli8fw24zli-ue4-4.26.2.drv' failed
```
Surprisingly, manual build with nix-shell finishes without any errors.

UPDATE.
Actually, buildPhase fails on the first run but happily continues, if I repeat the command. If I after that I fix `$out` environment variable (to set it to a user-writable place) and run install phase, resulting bash wrapper works and UE4Editor is launched successfully.
