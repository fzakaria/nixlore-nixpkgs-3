From: "qrilka" <qrilka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: glXChooseVisual failed
Date: Fri, 14 Dec 2018 21:54:42 +0000
Message-ID: <47932.c447490515@nixpkgs.nixlore.dev>
In-Reply-To: <47932@nixpkgs.nixlore.dev>
References: <47932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47932#issuecomment-447490515
X-GitHub-Login: qrilka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see the same on 18.09 with an Intel card, tried both system-level install and in user env
```
[2018-12-15 00:49:14] Extracting package...
[2018-12-15 00:49:20] Installing update...
[2018-12-15 00:49:24] Cleaning up...
[2018-12-15 00:49:24] Update complete, launching Steam...
[2018-12-15 00:49:24] Shutdown
Restarting Steam by request...
Running Steam on nixos 18.09.1676.7e88992a8c7 64-bit
STEAM_RUNTIME has been set by the user to: /steamrt
Pins potentially out-of-date, rebuilding...
mkdir: cannot create directory ‘/nix/store/rm90i54kayq2wzv40m4zk84gi9lmad68-steam-fhs/steamrt/pinned_libs_32’: Read-only file system
mkdir: cannot create directory ‘/nix/store/rm90i54kayq2wzv40m4zk84gi9lmad68-steam-fhs/steamrt/pinned_libs_64’: Read-only file system
Installing breakpad exception handler for appid(steam)/version(1543346820)
Installing breakpad exception handler for appid(steam)/version(1543346820)
Installing breakpad exception handler for appid(steam)/version(1543346820)
[1215/004924.990254:INFO:crash_reporting.cc(216)] Crash reporting enabled for process: browser
[1215/004925.006568:WARNING:crash_reporting.cc(255)] Failed to set crash key: UserID with value: 0
[1215/004925.006645:WARNING:crash_reporting.cc(255)] Failed to set crash key: BuildID with value: 1543263366
[1215/004925.006653:WARNING:crash_reporting.cc(255)] Failed to set crash key: SteamUniverse with value: Public
[1215/004925.006658:WARNING:crash_reporting.cc(255)] Failed to set crash key: Vendor with value: Valve
[1215/004925.013462:ERROR:gpu_process_transport_factory.cc(1026)] Lost UI shared context.
[2018-12-15 00:49:24] Startup - updater built Nov 26 2018 20:15:21
[2018-12-15 00:49:24] Verifying installation...
[2018-12-15 00:49:24] Verification complete
glXChooseVisual failed
glXChooseVisual failedMain.cpp (332) : Assertion Failed: Fatal Error: glXChooseVisual failed
Main.cpp (332) : Assertion Failed: Fatal Error: glXChooseVisual failed
Installing breakpad exception handler for appid(steam)/version(1543346820)
assert_20181215004926_5.dmp[13765]: Uploading dump (out-of-process)
/tmp/dumps/assert_20181215004926_5.dmp
assert_20181215004926_5.dmp[13765]: Finished uploading minidump (out-of-process): success = yes
assert_20181215004926_5.dmp[13765]: response: CrashID=bp-cb463fe4-c284-4414-8f30-e8ce02181214
assert_20181215004926_5.dmp[13765]: file ''/tmp/dumps/assert_20181215004926_5.dmp'', upload yes: ''CrashID=bp-cb463fe4-c284-4414-8f30-e8ce02181214''
```
nix-info:
```
[kirill@qnixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.9, NixOS, 18.09.1676.7e88992a8c7 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(kirill): `""`
 - channels(root): `"nixos-18.09.1676.7e88992a8c7, nixpkgs-18.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos
```
