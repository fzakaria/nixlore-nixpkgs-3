From: "yvt" <yvt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fixing ue4 package
Date: Sun, 02 May 2021 01:40:33 +0000
Message-ID: <17162.c830721731@nixpkgs.nixlore.dev>
In-Reply-To: <17162@nixpkgs.nixlore.dev>
References: <17162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17162#issuecomment-830721731
X-GitHub-Login: yvt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/yvt/nixpkgs/commit/49be2c828875522289e2250307e85c48625bccc7

patchelf crashes during `autoPatchelfHook`:

```
searching for dependencies of /nix/store/ihw6pfdaa0pflxyxrgywfim96kph3prw-ue4-4.26.2/share/UnrealEngine/Engine/Plugins/Experimental/VirtualProductionUtilities/Binaries/Linux/libUE4Editor-VPBookmarkEditor.debug
/nix/store/rsmzkhkdwwyy0891gzcgkynxbv1avicj-auto-patchelf-hook/nix-support/setup-hook: line 12: 110663 Segmentation fault      (core dumped) patchelf "$@"
Command failed: patchelf --remove-rpath /nix/store/ihw6pfdaa0pflxyxrgywfim96kph3prw-ue4-4.26.2/share/UnrealEngine/Engine/Plugins/Experimental/VirtualProductionUtilities/Binaries/Linux/libUE4Editor-VPBookmarkEditor.debug
builder for '/nix/store/i4bj7sbm7vyl1pnwznksf5w0ha7r5yy1-ue4-4.26.2.drv' failed with exit code 1
error: build of '/nix/store/i4bj7sbm7vyl1pnwznksf5w0ha7r5yy1-ue4-4.26.2.drv' failed
```
