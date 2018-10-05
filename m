From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam: glXChooseVisual failed
Date: Fri, 05 Oct 2018 20:51:16 +0000
Message-ID: <47932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47932
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
This started on unstable on the 4th or the 3rd of October.
Not really sure what's wrong, here's the log from the terminal.
```
cp: cannot create regular file '/home/okina/.local/share/Steam/bootstrap.tar.xz': Permission denied
Running Steam on nixos 19.03pre154487.0a7e258012b 64-bit
STEAM_RUNTIME has been set by the user to: /steamrt
Pins potentially out-of-date, rebuilding...
mkdir: cannot create directory ‘/nix/store/55zx8k453ji0iaxh0q97bjl084nsg0ya-steam-fhs/steamrt/pinned_libs_32’: Read-only file system
mkdir: cannot create directory ‘/nix/store/55zx8k453ji0iaxh0q97bjl084nsg0ya-steam-fhs/steamrt/pinned_libs_64’: Read-only file system
Installing breakpad exception handler for appid(steam)/version(1536436120)
Installing breakpad exception handler for appid(steam)/version(1536436120)
Installing breakpad exception handler for appid(steam)/version(1536436120)
Installing breakpad exception handler for appid(steam)/version(1536436120)
[2018-10-05 15:50:00] Startup - updater built Sep  8 2018 19:20:58
Looks like steam didn't shutdown cleanly, scheduling immediate update check
[2018-10-05 15:50:00] Checking for update on startup
[2018-10-05 15:50:00] Checking for available updates...
[2018-10-05 15:50:00] Download skipped: /client/steam_client_ubuntu12 version 1536436120, installed version 1536436120
[2018-10-05 15:50:00] Nothing to do
[2018-10-05 15:50:00] Verifying installation...
[2018-10-05 15:50:00] Performing checksum verification of executable files
[2018-10-05 15:50:00] Verification complete
glXChooseVisual failed
glXChooseVisual failedMain.cpp (326) : Assertion Failed: Fatal Error: glXChooseVisual failed
Main.cpp (326) : Assertion Failed: Fatal Error: glXChooseVisual failed
Installing breakpad exception handler for appid(steam)/version(1536436120)
[1005/155001.416195:WARNING:crash_reporting.cc(254)] Failed to set crash key: UserID with value: 0
[1005/155001.416234:WARNING:crash_reporting.cc(254)] Failed to set crash key: BuildID with value: 1536434509
[1005/155001.416237:WARNING:crash_reporting.cc(254)] Failed to set crash key: SteamUniverse with value: Public
[1005/155001.416241:WARNING:crash_reporting.cc(254)] Failed to set crash key: Version with value: 1536434509
[1005/155001.416244:WARNING:crash_reporting.cc(254)] Failed to set crash key: ProductName with value: cefwebhelper
[1005/155001.416247:WARNING:crash_reporting.cc(254)] Failed to set crash key: Vendor with value: Valve
assert_20181005155001_6.dmp[7985]: Uploading dump (out-of-process)
/tmp/dumps/assert_20181005155001_6.dmp
[1005/155001.437467:WARNING:crash_reporting.cc(254)] Failed to set crash key: UserID with value: 0
[1005/155001.437568:WARNING:crash_reporting.cc(254)] Failed to set crash key: BuildID with value: 1536434509
[1005/155001.437572:WARNING:crash_reporting.cc(254)] Failed to set crash key: SteamUniverse with value: Public
[1005/155001.437576:WARNING:crash_reporting.cc(254)] Failed to set crash key: Version with value: 1536434509
[1005/155001.437579:WARNING:crash_reporting.cc(254)] Failed to set crash key: ProductName with value: cefwebhelper
[1005/155001.437582:WARNING:crash_reporting.cc(254)] Failed to set crash key: Vendor with value: Valve
html_chrome.cpp (394) : Assertion Failed: CefCrashReportingEnabled()
[1005/155001.438686:WARNING:crash_reporting.cc(254)] Failed to set crash key: SteamUniverse with value: Dev
[1005/155001.439062:WARNING:crash_reporting.cc(254)] Failed to set crash key: UserID with value: 0
[1005/155001.439074:WARNING:crash_reporting.cc(254)] Failed to set crash key: BuildID with value: 1536436120
[1005/155001.439080:WARNING:crash_reporting.cc(254)] Failed to set crash key: SteamUniverse with value: Public
[1005/155001.439087:WARNING:crash_reporting.cc(254)] Failed to set crash key: Version with value: 1536436120
[1005/155001.439093:WARNING:crash_reporting.cc(254)] Failed to set crash key: ProductName with value: cefwebhelper
[1005/155001.439098:WARNING:crash_reporting.cc(254)] Failed to set crash key: Vendor with value: Valve
assert_20181005155001_6.dmp[7985]: Finished uploading minidump (out-of-process): success = yes
assert_20181005155001_6.dmp[7985]: response: CrashID=bp-b11a9abc-1460-49a4-82fb-39a002181005
assert_20181005155001_6.dmp[7985]: file ''/tmp/dumps/assert_20181005155001_6.dmp'', upload yes: ''CrashID=bp-b11a9abc-1460-49a4-82fb-39a002181005''
html_chrome.cpp (394) : Assertion Failed: CefCrashReportingEnabled()
zsh: segmentation fault  steam
```

### Steps to reproduce
Be on latest unstable, try to run steam.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.12, NixOS, 19.03pre154487.0a7e258012b (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-19.03pre154487.0a7e258012b, nixpkgs-19.03pre153206.f753852e11d"`
 - channels(okina): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47932
