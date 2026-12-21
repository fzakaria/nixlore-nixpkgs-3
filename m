From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnetCorePackages.dotnet_{10..11}.vmr: use system libraries
Date: Mon, 21 Dec 2026 13:24:01 +0000
Message-ID: <603906.c7913475964@nixpkgs.nixlore.dev>
In-Reply-To: <603906@nixpkgs.nixlore.dev>
References: <603906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603906#issuecomment-7913475964
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221132401.acYMFguyNEnzto7fDz04O9k0jPsnNgWpMF2xqQYBHEA@z>

I'm seeing intermittent crashes, e.g.

```
Program terminated with signal SIGABRT, Aborted.
#0  0x00007ffff78a186c in __pthread_kill_implementation () from /nix/store/fnbham638axrrfpkmkhrmkhs50d76cyh-glibc-2.44-79/lib/libc.so.6
[Current thread is 1 (Thread 0x7fbe7aff16c0 (LWP 3064001))]
(gdb) bt
#0  0x00007ffff78a186c in __pthread_kill_implementation () from /nix/store/fnbham638axrrfpkmkhrmkhs50d76cyh-glibc-2.44-79/lib/libc.so.6
#1  0x00007ffff78428be in raise () from /nix/store/fnbham638axrrfpkmkhrmkhs50d76cyh-glibc-2.44-79/lib/libc.so.6
#2  0x00007ffff782943f in abort () from /nix/store/fnbham638axrrfpkmkhrmkhs50d76cyh-glibc-2.44-79/lib/libc.so.6
#3  0x00007ffff74fdc79 in PROCAbort () from /var/tmp/nix-shell.QvfVeA/dotnet-10.0.116/.dotnet/shared/Microsoft.NETCore.App/10.0.16/libcoreclr.so
#4  0x00007ffff74fdb7c in TerminateProcess () from /var/tmp/nix-shell.QvfVeA/dotnet-10.0.116/.dotnet/shared/Microsoft.NETCore.App/10.0.16/libcoreclr.so
#5  0x00007ffff7343bab in EEPolicy::HandleFatalError(unsigned int, unsigned long, char16_t const*, _EXCEPTION_POINTERS*, char16_t const*, char16_t const*) ()
   from /var/tmp/nix-shell.QvfVeA/dotnet-10.0.116/.dotnet/shared/Microsoft.NETCore.App/10.0.16/libcoreclr.so
#6  0x00007ffff72cd6df in Thread::VirtualUnwindToFirstManagedCallFrame(_CONTEXT*) () from /var/tmp/nix-shell.QvfVeA/dotnet-10.0.116/.dotnet/shared/Microsoft.NETCore.App/10.0.16/libcoreclr.so
#7  0x00007ffff736ac56 in JIT_PatchpointWorkerWorkerWithPolicy () from /var/tmp/nix-shell.QvfVeA/dotnet-10.0.116/.dotnet/shared/Microsoft.NETCore.App/10.0.16/libcoreclr.so
#8  0x00007ffff74c3a29 in JIT_Patchpoint () from /var/tmp/nix-shell.QvfVeA/dotnet-10.0.116/.dotnet/shared/Microsoft.NETCore.App/10.0.16/libcoreclr.so
#9  0x00007fff7d2c1afa in ?? ()
#10 0x0000000000000000 in ?? ()
```

Which looks like it might be something to do with libunwind.
