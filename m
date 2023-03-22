From: "amphitheres" <amphitheres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: glXChooseVisual failed
Date: Wed, 22 Mar 2023 23:27:21 +0000
Message-ID: <47932.c1480381689@nixpkgs.nixlore.dev>
In-Reply-To: <47932@nixpkgs.nixlore.dev>
References: <47932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47932#issuecomment-1480381689
X-GitHub-Login: amphitheres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am experiencing this issue on nixos 22.11.

#### Terminal output:
```
steam.sh[19327]: Running Steam on nixos 22.11 64-bit
steam.sh[19327]: STEAM_RUNTIME is enabled automatically
setup.sh[19407]: Steam runtime environment up-to-date!
run.sh[19419]: Warning: An unexpected error occurred while executing "/sbin/ldconfig -XNv", the exit status was 127
steam.sh[19327]: Steam client's requirements are satisfied
[2023-03-22 19:20:43] Startup - updater built Mar 20 2023 22:18:25
[2023-03-22 19:20:43] Startup - Steam Client launched with: '/home/amphitheres/.local/share/Steam/ubuntu12_32/steam'
Installing breakpad exception handler for appid(steam)/version(1679359315)/tid(19442)
Looks like steam didn't shutdown cleanly, scheduling immediate update check
[2023-03-22 19:20:43] Loading cached metrics from disk (/home/amphitheres/.local/share/Steam/package/steam_client_metrics.bin)
[2023-03-22 19:20:43] Failed to load cached hosts file (File 'update_hosts_cached.vdf' not found), using defaults
[2023-03-22 19:20:43] Using the following download hosts for Public, Realm steamglobal
[2023-03-22 19:20:43] 1. http://media.steampowered.com, /client/, Realm 'steamglobal', weight was 1, source = 'baked in'
Installing breakpad exception handler for appid(steam)/version(1679359315)/tid(19443)
[2023-03-22 19:20:43] Checking for update on startup
[2023-03-22 19:20:43] Checking for available updates...
[2023-03-22 19:20:43] Downloading manifest: http://media.steampowered.com/client/steam_client_ubuntu12
[2023-03-22 19:20:43] Manifest download: send request
Installing breakpad exception handler for appid(steam)/version(1679359315)/tid(19444)
[2023-03-22 19:20:43] Manifest download: waiting for download to finish
[2023-03-22 19:20:44] Manifest download: finished
[2023-03-22 19:20:44] Download skipped: /client/steam_client_ubuntu12 version 1679359315, installed version 1679359315, existing pending version 0
[2023-03-22 19:20:44] Nothing to do
[2023-03-22 19:20:44] Verifying installation...
[2023-03-22 19:20:44] Performing checksum verification of executable files
[2023-03-22 19:20:45] Verification complete
Loaded SDL version 3.0.0-1117-g727c7d4e2
XRRGetOutputInfo Workaround: initialized with override: 0 real: 0xf7106790
XRRGetCrtcInfo Workaround: initialized with override: 0 real: 0xf7105060
GetWin32Stats: display was not open yet, good
steamwebhelper.sh[19446]: Runtime for steamwebhelper: defaulting to /home/amphitheres/.local/share/Steam/ubuntu12_64/steam-runtime-heavy
steamwebhelper.sh[19446]: glibc >= 2.34, partially disabling sandbox until CEF supports clone3()
Installing breakpad exception handler for appid(steam)/version(1679359315)/tid(19451)
glXChooseVisual failed
glXChooseVisual failedsrc/steamUI/Main.cpp (425) : Assertion Failed: Error: glXChooseVisual failed
src/steamUI/Main.cpp (425) : Assertion Failed: Error: glXChooseVisual failed
Installing breakpad exception handler for appid(steam)/version(1679359315)/tid(19442)
assert_20230322192045_7.dmp[19474]: Uploading dump (out-of-process)
/tmp/dumps/assert_20230322192045_7.dmp
assert_20230322192045_7.dmp[19474]: Finished uploading minidump (out-of-process): success = no
assert_20230322192045_7.dmp[19474]: error: Peer certificate cannot be authenticated with given CA certificates
assert_20230322192045_7.dmp[19474]: file ''/tmp/dumps/assert_20230322192045_7.dmp'', upload no: ''Peer certificate cannot be authenticated with given CA certificates''
crash_20230322192048_8.dmp[19516]: Uploading dump (out-of-process)
/tmp/dumps/crash_20230322192048_8.dmp
crash_20230322192048_8.dmp[19516]: Finished uploading minidump (out-of-process): success = no
crash_20230322192048_8.dmp[19516]: error: Peer certificate cannot be authenticated with given CA certificates
crash_20230322192048_8.dmp[19516]: file ''/tmp/dumps/crash_20230322192048_8.dmp'', upload no: ''Peer certificate cannot be authenticated with given CA certificates''
/home/amphitheres/.local/share/Steam/steam.sh: line 798: 19442 Segmentation fault      (core dumped) "$STEAMROOT/$STEAMEXEPATH" "$@"

```
Edit: Issue was related to an improper installation of steam. Following the directions on the wiki solved the issue. https://nixos.wiki/wiki/Steam
