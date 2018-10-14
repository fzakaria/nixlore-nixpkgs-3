From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11_beta: reinit at 410.57
Date: Sun, 14 Oct 2018 16:43:54 +0000
Message-ID: <45030.c429641650@nixpkgs.nixlore.dev>
In-Reply-To: <45030@nixpkgs.nixlore.dev>
References: <45030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45030#issuecomment-429641650
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@baracoder Unfortunately I still get the error mentioned by @jb55 when starting steam. I'm using a recent nixos-unstable (0a7e258012b60cbe530a756f09a4f2516786d370) with the commits in this PR cherry-picked. Here's the full error when launched from the CLI:
```
cp: cannot create regular file '/home/infinisil/.local/share/Steam/bootstrap.tar.xz': Permission denied
Running Steam on nixos 19.03.git.4b6d3a7a779 64-bit
STEAM_RUNTIME has been set by the user to: /steamrt
Pins potentially out-of-date, rebuilding...
mkdir: cannot create directory ‘/nix/store/55zx8k453ji0iaxh0q97bjl084nsg0ya-steam-fhs/steamrt/pinned_libs_32’: Read-only file system
mkdir: cannot create directory ‘/nix/store/55zx8k453ji0iaxh0q97bjl084nsg0ya-steam-fhs/steamrt/pinned_libs_64’: Read-only file system
Installing breakpad exception handler for appid(steam)/version(1539393410)
Installing breakpad exception handler for appid(steam)/version(1539393410)
Installing breakpad exception handler for appid(steam)/version(1539393410)
Installing breakpad exception handler for appid(steam)/version(1539393410)
[2018-10-14 18:38:55] Startup - updater built Oct 13 2018 00:47:09
Looks like steam didn't shutdown cleanly, scheduling immediate update check
[2018-10-14 18:38:55] Checking for update on startup
[2018-10-14 18:38:55] Checking for available updates...
[2018-10-14 18:38:56] Download skipped: /client/steam_client_ubuntu12 version 1539393410, installed version 1539393410
[2018-10-14 18:38:56] Nothing to do
[2018-10-14 18:38:56] Verifying installation...
[2018-10-14 18:38:56] Performing checksum verification of executable files
[2018-10-14 18:38:56] Verification complete
glXChooseVisual failed
glXChooseVisual failedMain.cpp (326) : Assertion Failed: Fatal Error: glXChooseVisual failed
Main.cpp (326) : Assertion Failed: Fatal Error: glXChooseVisual failed
Installing breakpad exception handler for appid(steam)/version(1539393410)
[1014/183857.193658:INFO:crash_reporting.cc(216)] Crash reporting enabled for process: browser
[1014/183857.204353:WARNING:crash_reporting.cc(255)] Failed to set crash key: UserID with value: 0
[1014/183857.204391:WARNING:crash_reporting.cc(255)] Failed to set crash key: BuildID with value: 1539391679
[1014/183857.204405:WARNING:crash_reporting.cc(255)] Failed to set crash key: SteamUniverse with value: Public
[1014/183857.204408:WARNING:crash_reporting.cc(255)] Failed to set crash key: Vendor with value: Valve
[1014/183857.208732:ERROR:gpu_process_transport_factory.cc(1026)] Lost UI shared context.
assert_20181014183857_6.dmp[15586]: Uploading dump (out-of-process)
/tmp/dumps/assert_20181014183857_6.dmp
assert_20181014183857_6.dmp[15586]: Finished uploading minidump (out-of-process): success = yes
assert_20181014183857_6.dmp[15586]: response: CrashID=bp-5fbcce31-6fff-4d8f-ab12-4f5582181014
assert_20181014183857_6.dmp[15586]: file ''/tmp/dumps/assert_20181014183857_6.dmp'', upload yes: ''CrashID=bp-5fbcce31-6fff-4d8f-ab12-4f5582181014''
```
[`glxinfo` output](https://gist.github.com/Infinisil/0c60daefa961122e94b1cf7f4b5dd9ee).

I'm using `linuxPackages_latest`, 4.18.12

Graphics card (from `lspci`): NVIDIA Corporation GM200 [GeForce GTX 980 Ti] (rev a1)

Do I need to do something special to have 32 bit stuff enabled?
