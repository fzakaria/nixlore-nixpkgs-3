From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnetCorePackages.dotnet_{10..11}.vmr: use system libraries
Date: Wed, 23 Dec 2026 13:11:22 +0000
Message-ID: <603906.rc5032964921@nixpkgs.nixlore.dev>
In-Reply-To: <603906.rc4989520265@nixpkgs.nixlore.dev>
References: <603906@nixpkgs.nixlore.dev> <603906.rc4989520265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603906#discussion_r5032964921
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223131122._6HxhMb8EN-nOi1842HnpEdA4IYRVDFxKQRxj2dul38@z>

> diff --git a/pkgs/development/compilers/dotnet/source/vmr.nix b/pkgs/development/compilers/dotnet/source/vmr.nix
> @@ -513,7 +523,7 @@ stdenv.mkDerivation {
>    ]
>    ++ lib.optionals (lib.versionAtLeast version "10" && hasRuntime) [
>      "--with-system-libs"
> -    "brotli"
> +    "all"

I just wanted to make sure we have a test that covers this, but we do:

```
$ nix build -f. dotnetCorePackages.dotnet_11.sdk.tests.console.cs.aot
error: Cannot build '/nix/store/hsb8mmm7wznkpnvqr3m2290aag8pinvh-dotnet-sdk-wrapped-11.0.101-test-console-aot-cs.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/59ffg6vag66imggrcs28ah0drvbyzcvq-dotnet-sdk-wrapped-11.0.101-test-console-aot-cs
       Last 23 log lines:
       > Running phase: unpackPhase
       > The template "Console App" was created successfully.
       >
       > Running phase: patchPhase
       > Running phase: configureNuget
       > The template "NuGet Config" was created successfully.
       >
       > Processing post-creation actions...
       >
       >
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       >   Determining projects to restore...
       >   Restored /build/test/test.csproj (in 157 ms).
       >   Determining projects to restore...
       >   All projects are up-to-date for restore.
       >   test -> /build/test/bin/Release/net11.0/linux-x64/test.dll
       >   Generating native code
       >   /nix/store/s416crz0daqjbma8bmcb0rwadzvdq0vk-binutils-2.46/bin/ld.bfd: cannot find -lzstd: No such file or directory
       > collect2 : error : ld returned 1 exit status [/build/test/test.csproj]
```
