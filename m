From: "eoli3n" <eoli3n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam not working
Date: Thu, 13 Feb 2020 15:11:45 +0000
Message-ID: <80025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80025
X-GitHub-Login: eoli3n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Launching steam pure client doesn't work

**To Reproduce**
Install package "steam"
Run "steam" cmd
https://github.com/eoli3n/nix-config/blob/master/modules/includes/desktop-packages.nix#L27

**Expected behavior**
Steam running

**Logs**
```
$ steam
cp: cannot create regular file '/home/user/.local/share/Steam/bootstrap.tar.xz': Permission denied
Running Steam on nixos 20.03pre212208.8130f3c1c2b 64-bit
STEAM_RUNTIME has been set by the user to: /steamrt
/home/user/.local/share/Steam/ubuntu12_32/steam
Installing breakpad exception handler for appid(steam)/version(1581460722)
Installing breakpad exception handler for appid(steam)/version(1581460722)
Installing breakpad exception handler for appid(steam)/version(1581460722)
Installing breakpad exception handler for appid(steam)/version(1581460722)
[2020-02-13 16:03:36] Startup - updater built Feb 11 2020 19:26:28
Looks like steam didn't shutdown cleanly, scheduling immediate update check
[2020-02-13 16:03:36] Checking for update on startup
[2020-02-13 16:03:36] Checking for available updates...
[2020-02-13 16:03:36] Downloading manifest: client-download.steampowered.com/client/steam_client_ubuntu12
[2020-02-13 16:03:36] Download skipped: /client/steam_client_ubuntu12 version 1581460722, installed version 1581460722
[2020-02-13 16:03:36] Nothing to do
[2020-02-13 16:03:36] Verifying installation...
[2020-02-13 16:03:36] Performing checksum verification of executable files
[2020-02-13 16:03:37] Verification complete
glXChooseVisual failed
glXChooseVisual failedMain.cpp (333) : Assertion Failed: Fatal Error: glXChooseVisual failed
Main.cpp (333) : Assertion Failed: Fatal Error: glXChooseVisual failed
Installing breakpad exception handler for appid(steam)/version(1581460722)
STEAM_RUNTIME_HEAVY: ./steam-runtime-heavy
[0213/160337.821293:INFO:crash_reporting.cc(247)] Crash reporting enabled for process: browser
[0213/160337.849657:WARNING:crash_reporting.cc(286)] Failed to set crash key: UserID with value: 0
[0213/160337.849738:WARNING:crash_reporting.cc(286)] Failed to set crash key: BuildID with value: 1581449474
[0213/160337.849742:WARNING:crash_reporting.cc(286)] Failed to set crash key: SteamUniverse with value: Public
[0213/160337.849745:WARNING:crash_reporting.cc(286)] Failed to set crash key: Vendor with value: Valve
assert_20200213160337_6.dmp[5237]: Uploading dump (out-of-process)
/tmp/dumps/assert_20200213160337_6.dmp
[0213/160337.892185:WARNING:crash_reporting.cc(286)] Failed to set crash key: UserID with value: 0
[0213/160337.892235:WARNING:crash_reporting.cc(286)] Failed to set crash key: BuildID with value: 1581449474
[0213/160337.892239:WARNING:crash_reporting.cc(286)] Failed to set crash key: SteamUniverse with value: Public
[0213/160337.892242:WARNING:crash_reporting.cc(286)] Failed to set crash key: Vendor with value: Valve
[0213/160337.892881:INFO:crash_reporting.cc(247)] Crash reporting enabled for process: gpu-process
[0213/160337.921878:ERROR:sandbox_linux.cc(369)] InitializeSandbox() called with multiple threads in process gpu-process.
[0213/160337.947530:WARNING:crash_reporting.cc(286)] Failed to set crash key: UserID with value: 0
[0213/160337.947585:WARNING:crash_reporting.cc(286)] Failed to set crash key: BuildID with value: 1581449474
[0213/160337.947589:WARNING:crash_reporting.cc(286)] Failed to set crash key: SteamUniverse with value: Public
[0213/160337.947592:WARNING:crash_reporting.cc(286)] Failed to set crash key: Vendor with value: Valve
[0213/160337.948284:INFO:crash_reporting.cc(247)] Crash reporting enabled for process: utility
assert_20200213160337_6.dmp[5237]: Finished uploading minidump (out-of-process): success = yes
assert_20200213160337_6.dmp[5237]: response: CrashID=bp-6bec177d-33a9-4fa6-8544-6b58c2200213
assert_20200213160337_6.dmp[5237]: file ''/tmp/dumps/assert_20200213160337_6.dmp'', upload yes: ''CrashID=bp-6bec177d-33a9-4fa6-8544-6b58c2200213''
```

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.100, NixOS, 20.03pre212208.8130f3c1c2b (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-20.03pre212208.8130f3c1c2b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: steam
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80025
