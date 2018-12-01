From: "kenogo" <kenogo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: glXChooseVisual failed
Date: Sat, 01 Dec 2018 23:42:25 +0000
Message-ID: <47932.c443468073@nixpkgs.nixlore.dev>
In-Reply-To: <47932@nixpkgs.nixlore.dev>
References: <47932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47932#issuecomment-443468073
X-GitHub-Login: kenogo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood 
Log is pretty much _exactly_ the same, but here you go anyways
```
cp: cannot create regular file '/home/keno/.local/share/Steam/bootstrap.tar.xz': Permission denied
Running Steam on nixos 19.03pre156996.c70ad805d21 64-bit
STEAM_RUNTIME has been set by the user to: /steamrt
Pins potentially out-of-date, rebuilding...
mkdir: cannot create directory ‘/nix/store/b28644zjwryy9vjmdjqi8b03p450aq1k-steam-fhs/steamrt/pinned_libs_32’: Read-only file system
mkdir: cannot create directory ‘/nix/store/b28644zjwryy9vjmdjqi8b03p450aq1k-steam-fhs/steamrt/pinned_libs_64’: Read-only file system
Installing breakpad exception handler for appid(steam)/version(1543346820)
Installing breakpad exception handler for appid(steam)/version(1543346820)
Installing breakpad exception handler for appid(steam)/version(1543346820)
Installing breakpad exception handler for appid(steam)/version(1543346820)
[2018-12-02 00:35:21] Startup - updater built Nov 26 2018 20:15:21
Looks like steam didn't shutdown cleanly, scheduling immediate update check
[2018-12-02 00:35:21] Checking for update on startup
[2018-12-02 00:35:21] Checking for available updates...
[2018-12-02 00:35:21] Downloading manifest: client-download.steampowered.com/client/steam_client_ubuntu12
[2018-12-02 00:35:22] Download skipped: /client/steam_client_ubuntu12 version 1543346820, installed version 1543346820
[2018-12-02 00:35:22] Nothing to do
[2018-12-02 00:35:22] Verifying installation...
[2018-12-02 00:35:22] Performing checksum verification of executable files
[2018-12-02 00:35:22] Verification complete
glXChooseVisual failed
glXChooseVisual failedMain.cpp (332) : Assertion Failed: Fatal Error: glXChooseVisual failed
Main.cpp (332) : Assertion Failed: Fatal Error: glXChooseVisual failed
Installing breakpad exception handler for appid(steam)/version(1543346820)
assert_20181202003522_6.dmp[29964]: Uploading dump (out-of-process)
/tmp/dumps/assert_20181202003522_6.dmp
[1202/003523.032568:INFO:crash_reporting.cc(216)] Crash reporting enabled for process: browser
[1202/003523.054576:WARNING:crash_reporting.cc(255)] Failed to set crash key: UserID with value: 0
[1202/003523.054686:WARNING:crash_reporting.cc(255)] Failed to set crash key: BuildID with value: 1543263366
[1202/003523.054692:WARNING:crash_reporting.cc(255)] Failed to set crash key: SteamUniverse with value: Public
[1202/003523.054698:WARNING:crash_reporting.cc(255)] Failed to set crash key: Vendor with value: Valve
[1202/003523.064014:ERROR:gpu_process_transport_factory.cc(1026)] Lost UI shared context.
assert_20181202003522_6.dmp[29964]: Finished uploading minidump (out-of-process): success = yes
assert_20181202003522_6.dmp[29964]: response: CrashID=bp-82f04764-0d5f-46f3-9686-b0ffa2181201
assert_20181202003522_6.dmp[29964]: file ''/tmp/dumps/assert_20181202003522_6.dmp'', upload yes: ''CrashID=bp-82f04764-0d5f-46f3-9686-b0ffa2181201''
```

- system: "x86_64-linux"
- host os: Linux 4.14.78, NixOS, 19.03pre156996.c70ad805d21 (Koi)
- multi-user?: no
- sandbox: no
- version: nix-env (Nix) 2.1.3
- channels(root): "nixos-unstable, nixpkgs-unstable"
- channels(keno): ""

I installed steam without root privileges from this repo's master branch.
