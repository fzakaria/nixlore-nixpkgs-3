From: "betalars" <betalars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: glXChooseVisual failed
Date: Mon, 14 Nov 2022 12:56:05 +0000
Message-ID: <47932.c1313646134@nixpkgs.nixlore.dev>
In-Reply-To: <47932@nixpkgs.nixlore.dev>
References: <47932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47932#issuecomment-1313646134
X-GitHub-Login: betalars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, despite using `programs.steam.enable = true;`, I unfortunately once again am encountering glXChooseVisual failed. :C

What I think is everything you need to know about my nix config:

```
  nixpkgs.config = {
    allowUnfree = true;
  };
  programs.steam.enable = true;
  
  services.xserver.videoDrivers = [ "amdgpu-pro" ];
```

This is my log:

```
steam.sh[1920]: Running Steam on nixos 22.11 64-bit
steam.sh[1920]: STEAM_RUNTIME is enabled automatically
setup.sh[2000]: Steam runtime environment up-to-date!
run.sh[2012]: Warning: An unexpected error occurred while executing "/sbin/ldconfig -XNv", the exit status was 127
steam.sh[1920]: Steam client's requirements are satisfied
[2022-11-14 13:44:25] Startup - updater built Oct 19 2022 00:56:08
[2022-11-14 13:44:25] Startup - Steam Client launched with: '/home/betalars/.local/share/Steam/ubuntu12_32/steam'
Installing breakpad exception handler for appid(steam)/version(1666144119)
Looks like steam didn't shutdown cleanly, scheduling immediate update check
[2022-11-14 13:44:25] Loading cached metrics from disk (/home/betalars/.local/share/Steam/package/steam_client_metrics.bin)
[2022-11-14 13:44:25] Failed to load cached hosts file (File 'update_hosts_cached.vdf' not found), using defaults
[2022-11-14 13:44:25] Using the following download hosts for Public, Realm steamglobal
[2022-11-14 13:44:25] 1. http://media.steampowered.com, /client/, Realm 'steamglobal', weight was 1, source = 'baked in'
Installing breakpad exception handler for appid(steam)/version(1666144119)
[2022-11-14 13:44:25] Checking for update on startup
[2022-11-14 13:44:25] Checking for available updates...
[2022-11-14 13:44:25] Downloading manifest: http://media.steampowered.com/client/steam_client_ubuntu12
[2022-11-14 13:44:25] Manifest download: send request
Installing breakpad exception handler for appid(steam)/version(1666144119)
[2022-11-14 13:44:25] Manifest download: waiting for download to finish
[2022-11-14 13:44:25] Manifest download: finished
[2022-11-14 13:44:25] Download skipped: /client/steam_client_ubuntu12 version 1666144119, installed version 1666144119, existing pending version 0
[2022-11-14 13:44:25] Nothing to do
[2022-11-14 13:44:25] Verifying installation...
[2022-11-14 13:44:25] Performing checksum verification of executable files
[2022-11-14 13:44:26] Verification complete
Loaded SDL version 2.25.0-7511446
Installing breakpad exception handler for appid(steam)/version(1666144119)
steamwebhelper.sh[2042]: Runtime for steamwebhelper: defaulting to /home/betalars/.local/share/Steam/ubuntu12_64/steam-runtime-heavy
steamwebhelper.sh[2042]: glibc >= 2.34, partially disabling sandbox until CEF supports clone3()
glXChooseVisual failed
glXChooseVisual failedsrc/steamUI/Main.cpp (388) : Assertion Failed: Error: glXChooseVisual failed
src/steamUI/Main.cpp (388) : Assertion Failed: Error: glXChooseVisual failed
Installing breakpad exception handler for appid(steam)/version(1666144119)
assert_20221114134426_7.dmp[2067]: Uploading dump (out-of-process)
/tmp/dumps/assert_20221114134426_7.dmp
assert_20221114134426_7.dmp[2067]: Finished uploading minidump (out-of-process): success = yes
assert_20221114134426_7.dmp[2067]: response: CrashID=bp-671eb4e9-7196-4e90-a6f7-3db832221114
assert_20221114134426_7.dmp[2067]: file ''/tmp/dumps/assert_20221114134426_7.dmp'', upload yes: ''CrashID=bp-671eb4e9-7196-4e90-a6f7-3db832221114''
crash_20221114134438_8.dmp[2115]: Uploading dump (out-of-process)
/tmp/dumps/crash_20221114134438_8.dmp
/home/betalars/.local/share/Steam/steam.sh: line 796:  2037 Segmentation fault      (core dumped) "$STEAMROOT/$STEAMEXEPATH" "$@"
crash_20221114134438_8.dmp[2115]: Finished uploading minidump (out-of-process): success = yes
crash_20221114134438_8.dmp[2115]: response: CrashID=bp-221c31d7-019e-41b7-ae71-ad8212221114
crash_20221114134438_8.dmp[2115]: file ''/tmp/dumps/crash_20221114134438_8.dmp'', upload yes: ''CrashID=bp-221c31d7-019e-41b7-ae71-ad8212221114''
```
The dump btw is not helpful, because it seems to use an unsupported text encoding.

I've tried disabeling blender-hip and setting the drivers to amdgpu, but after a rebuilt and reboot, the same error still consisted.

A system with basically the same config with the only difference being

```
  services = {
    xserver.videoDrivers = [ "nvidia" ];
  };
```

works on my laptop with a nvidia gpu.

So I would suspect something about amdgpu and/or amdgpupro is currently not working with steam, but as a novice I must say digging into this is far over my head.
