From: "akamaus" <akamaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fixing ue4 package
Date: Mon, 03 May 2021 04:22:09 +0000
Message-ID: <17162.c831011418@nixpkgs.nixlore.dev>
In-Reply-To: <17162@nixpkgs.nixlore.dev>
References: <17162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17162#issuecomment-831011418
X-GitHub-Login: akamaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strangely, after rerunning `buildPhase` I got `Engine/Binaries/Linux/UE4Editor` compiled in just five additional minutes. Unfortunately, it fails on SDL initialization, but I guess its a separate issue. I remember getting similar error when I was experimenting with running on Nixos UE4 built in ubuntu docker. Unfortunately, forgot how to tackle it.

```
[2021.05.02-18.23.41:197][  0]LogInit: Initializing SDL.
[2021.05.02-18.23.41:198][  0]LogInit: Warning: Could not initialize SDL: No available video device
[2021.05.02-18.23.41:198][  0]LogInit:  - Physical RAM available (not considering process quota): 63 GB (64169 MB, 65710068 KB, 67287109632 bytes)
[2021.05.02-18.23.41:198][  0]LogInit:  - VirtualMemoryAllocator pools will grow at scale 1.4
[2021.05.02-18.23.41:198][  0]LogInit:  - MemoryRangeDecommit() will be a no-op (re-run with -vmapoolevict to change)
[2021.05.02-18.23.41:221][  0]LogInit: Physics initialised using underlying interface: PhysX
[2021.05.02-18.23.41:242][  0]LogInit: Using OS detected language (en-US).
[2021.05.02-18.23.41:242][  0]LogInit: Using OS detected locale (en-US).
[2021.05.02-18.23.41:243][  0]LogTextLocalizationManager: No specific localization for 'en-US' exists, so the 'en' localization will be used.
[2021.05.02-18.23.41:405][  0]LogInit: Initializing SDL.
[2021.05.02-18.23.41:406][  0]LogInit: Warning: Could not initialize SDL: No available video device
[2021.05.02-18.23.41:406][  0]LogInit: Warning: FLinuxSplashState::InitSplashResources() : InitSDL() failed, there will be no splash.
[2021.05.02-18.23.41:406][  0]LogInit: Initializing SDL.
[2021.05.02-18.23.41:406][  0]LogInit: Warning: Could not initialize SDL: No available video device
[2021.05.02-18.23.41:406][  0]LogInit: Error: FLinuxApplication::CreateLinuxApplication() : InitSDL() failed, cannot create application instance.
[2021.05.02-18.23.41:406][  0]LogCore: FUnixPlatformMisc::RequestExit(bForce=true, ReturnCode=1)
[2021.05.02-18.23.41:406][  0]LogCore: FUnixPlatformMisc::RequestExit(1)
```
