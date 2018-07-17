From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mono50 doesn't include msbuild
Date: Tue, 17 Jul 2018 15:55:10 +0000
Message-ID: <29817.c405633331@nixpkgs.nixlore.dev>
In-Reply-To: <29817@nixpkgs.nixlore.dev>
References: <29817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29817#issuecomment-405633331
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notes on manual compilation so far:

- dotnet-install is automatically downloaded every build, and attempts to download prebuilt .NET SDK binaries whether they're already installed or not. I fixed it by cancelling the download with Ctrl-C, commenting out the lines to actually install it, and using `chmod -w` to keep it from being redownloaded (as there's no error handling for curl in the build script)
- The bootstrapped MSBuild needs it's interpreters patched. This caused an error, so I just patched the interpreter manually.
- `artifacts/Debug-MONO/bootstrap/net461/MSBuild/15.0/Bin/MSBuild.dll` does not exist. I'm trying to figure out why.
- The logs are in a binary format. MSBuild is required to play them back. I'm checking if the bootstrapped version will work.
- It did, but there are no errors. I'm going to see if I can symlink in the bootstrapped version to continue the build.
- I symlinked the bootstrap copy into that directory, and it continued with the build. This is clearly not the intended behavior, though.
- Additional symlinks were necessary, but I'm not sure that they're the right ones.
- Either way, it's getting much further in the build.
- This "worked," but produced no binaries.
- Apparently mono has a fork of MSBuild. I'm not sure if this is required, but I'll try it.
- The fork uses a Makefile. This is probably easier to integrate(?)
- It's a wrapper. Never mind.
- An automatically downloaded script needs interpreter patching. I'm not sure how this should be packaged.
- Possibly build, put a tarball somewhere, and build from that tarball using cached files (possibly modifying the script to do this)?
- The same error occurs, despite not changing anything other than the interpreters.
- I managed to get the Ubuntu MSBuild binaries to work by changing the wrapper script to: 
```
#!/bin/sh
MONO_GC_PARAMS="nursery-size=64m,$MONO_GC_PARAMS" exec /usr/bin/env mono $MONO_OPTIONS $(dirname $0)/../lib/mono/msbuild/15.0/bin/MSBuild.dll "$@"
```
With how difficult the build process is, this might be a viable option; it seems likely that the build process is hardcoded to FHS. Is there any precedent for *building* packages in an FHS-env?
