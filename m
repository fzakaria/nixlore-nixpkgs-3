From: "plchldr" <plchldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam: Hollow Knight freezes
Date: Sat, 24 Feb 2018 08:35:48 +0000
Message-ID: <35453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35453
X-GitHub-Login: plchldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I'd like to play Hollow Knight, but that doesn't seem to work ..
The game just freezes in the menu after a few seconds after launch or right after pressing an arrow key (audio continues), without any log output.
The only error I could find happens when exiting the game before it freezes:
```
Feb 24 09:13:01 desktop kernel: hollow_knight.x[8481]: segfault at 7facbe9fbfe8 ip 00007fac7c074f04 sp 00007ffcbdd1fad0 error 4 in libsteam_api.so[7fac7c05f000+33000]
Feb 24 09:13:01 desktop xsession[1343]: Game removed: AppID 367520 "", ProcID 8481
```
I've tried the "-noheap" launch option and the beta branch, same problem. As I'm using the default steam config, I thought I'd try this nativeOnly parameter:
```
environment.systemPackages = [
  (pkgs.steam.override { nativeOnly = true; })
];
```
But as it turns out, Steam misses some libs:
```
You are missing the following 32-bit libraries, and Steam may not run:
libvdpau.so.1
libva-x11.so.1
```
I fixed this with
```
  (pkgs.steam.override { nativeOnly = true; extraPkgs = pkgs: with pkgs.pkgsi686Linux; [libvdpau libva-full]; })
```
and now get
```
cp: cannot create regular file '/home/user/.local/share/Steam/bootstrap.tar.xz': Permission denied
Running Steam on nixos 17.09.3023.c882c4dd55e 64-bit
STEAM_RUNTIME has been set by the user to: /steamrt
Pins potentially out-of-date, rebuilding...
mkdir: cannot create directory ‘/nix/store/fqpvqp6czc93r8jfdqr4i2qgk69ii1an-steam-fhs/steamrt/pinned_libs_32’: Read-only file system
mkdir: cannot create directory ‘/nix/store/fqpvqp6czc93r8jfdqr4i2qgk69ii1an-steam-fhs/steamrt/pinned_libs_64’: Read-only file system
Installing breakpad exception handler for appid(steam)/version(1513371133)
Installing breakpad exception handler for appid(steam)/version(1513371133)
Installing breakpad exception handler for appid(steam)/version(1513371133)
Installing breakpad exception handler for appid(steam)/version(1513371133)
Installing breakpad exception handler for appid(steam)/version(1513371133)
Installing breakpad exception handler for appid(steam)/version(1513371133)
Installing breakpad exception handler for appid(steam)/version(1513371133)
Installing breakpad exception handler for appid(steam)/version(1513371133)
Installing breakpad exception handler for appid(steam)/version(1513371133)
Installing breakpad exception handler for appid(steam)/version(1513371133)
Installing breakpad exception handler for appid(steam)/version(1513371133)
Installing breakpad exception handler for appid(steam)/version(1513371133)
Installing breakpad exception handler for appid(steam)/version(1513371133)
Installing breakpad exception handler for appid(steam)/version(1513371133)
Installing breakpad exception handler for appid(steam)/version(1513371133)
Installing breakpad exception handler for appid(steam)/version(1513371133)

** (steam:5917): WARNING **: Ignoring invalid property 'autoconnect-priority'

** (steam:5917): WARNING **: Unknown setting 'proxy'

** (steam:5917): WARNING **: Ignoring invalid property 'route-data'

** (steam:5917): WARNING **: Ignoring invalid property 'address-data'

** (steam:5917): WARNING **: Ignoring invalid property 'route-data'

** (steam:5917): WARNING **: Ignoring invalid property 'address-data'

** (steam:5917): WARNING **: Unknown device type 14
Installing breakpad exception handler for appid(steam)/version(1513371133)

** (steam:5917): WARNING **: Ignoring invalid property 'autoconnect-priority'

** (steam:5917): WARNING **: Unknown setting 'proxy'

** (steam:5917): WARNING **: Ignoring invalid property 'route-data'

** (steam:5917): WARNING **: Ignoring invalid property 'address-data'

** (steam:5917): WARNING **: Ignoring invalid property 'route-data'

** (steam:5917): WARNING **: Ignoring invalid property 'address-data'

** (steam:5917): WARNING **: Unknown setting 'proxy'

** (steam:5917): WARNING **: Ignoring invalid property 'route-data'

** (steam:5917): WARNING **: Ignoring invalid property 'address-data'

** (steam:5917): WARNING **: Ignoring invalid property 'route-data'

** (steam:5917): WARNING **: Ignoring invalid property 'address-data'

** (steam:5917): WARNING **: Unknown setting 'proxy'

** (steam:5917): WARNING **: Ignoring invalid property 'route-data'

** (steam:5917): WARNING **: Ignoring invalid property 'address-data'

** (steam:5917): WARNING **: Ignoring invalid property 'route-data'

** (steam:5917): WARNING **: Ignoring invalid property 'address-data'

** (steam:5917): WARNING **: Ignoring invalid property 'autoconnect-priority'

** (steam:5917): WARNING **: Unknown setting 'proxy'

** (steam:5917): WARNING **: Ignoring invalid property 'route-data'

** (steam:5917): WARNING **: Ignoring invalid property 'address-data'

** (steam:5917): WARNING **: Ignoring invalid property 'route-data'

** (steam:5917): WARNING **: Ignoring invalid property 'address-data'

** (steam:5917): WARNING **: Unknown setting 'proxy'

** (steam:5917): WARNING **: Ignoring invalid property 'route-data'

** (steam:5917): WARNING **: Ignoring invalid property 'address-data'

** (steam:5917): WARNING **: Ignoring invalid property 'route-data'

** (steam:5917): WARNING **: Ignoring invalid property 'address-data'

** (steam:5917): WARNING **: Unknown setting 'proxy'

** (steam:5917): WARNING **: Ignoring invalid property 'route-data'

** (steam:5917): WARNING **: Ignoring invalid property 'address-data'

** (steam:5917): WARNING **: Ignoring invalid property 'route-data'

** (steam:5917): WARNING **: Ignoring invalid property 'address-data'
Generating new string page texture 2: 48x256, total string texture memory is 49.15 KB
Generating new string page texture 3: 256x256, total string texture memory is 311.30 KB
Installing breakpad exception handler for appid(steam)/version(1513371133)
Installing breakpad exception handler for appid(steam)/version(1513371133)
Installing breakpad exception handler for appid(steam)/version(1513371133)
Fatal : VkResult is "ERROR_INITIALIZATION_FAILED" in /home/pgriffais/src/Vulkan/base/vulkanexamplebase.cpp at line 823
vulkandriverquery: /home/pgriffais/src/Vulkan/base/vulkanexamplebase.cpp:823: void VulkanExampleBase::initVulkan(): Assertion `res == VK_SUCCESS' failed.
[0224/090013.325329:ERROR:web_plugin_impl.cc(38)] Widevine registration is not supported after context initialization
Installing breakpad exception handler for appid(steam)/version(1513371133)
roaming config store loaded successfully - 3816 bytes.
migrating temporary roaming config store
Failed to init SteamVR because it isn't installed
[0224/090014.325888:ERROR:web_plugin_impl.cc(38)] Widevine registration is not supported after context initialization
ExecCommandLine: "'/home/user/.local/share/Steam/ubuntu12_32/steam'"
process 5917: arguments to dbus_connection_ref() were incorrect, assertion "connection->generation == _dbus_current_generation" failed in file dbus-connection.c line 2688.
This is normally a bug in some application using the D-Bus library.
  D-Bus not built with -rdynamic so unable to print a backtrace
[2018-02-24 09:00:10] Startup - updater built Dec 15 2017 11:47:44
Looks like steam didn't shutdown cleanly, scheduling immediate update check
[2018-02-24 09:00:10] Checking for update on startup
[2018-02-24 09:00:10] Checking for available updates...
[2018-02-24 09:00:10] Download skipped: /client/steam_client_ubuntu12 version 1513371133, installed version 1513371133
[2018-02-24 09:00:10] Nothing to do
[2018-02-24 09:00:10] Verifying installation...
[2018-02-24 09:00:10] Performing checksum verification of executable files
[2018-02-24 09:00:11] Verification complete
assert_20180224090010_1.dmp[6019]: Uploading dump (out-of-process)
/tmp/dumps/assert_20180224090010_1.dmp
/home/user/.local/share/Steam/steam.sh: line 927:  5917 Aborted                 $STEAM_DEBUGGER "$STEAMROOT/$STEAMEXEPATH" "$@"
Refresh rate: 0
Refresh rate: 0
Refresh rate: 0
Refresh rate: 0
Refresh rate: 0
Refresh rate: 0
Refresh rate: 0
Refresh rate: 0
Refresh rate: 0
assert_20180224090010_1.dmp[6019]: Finished uploading minidump (out-of-process): success = yes
assert_20180224090010_1.dmp[6019]: response: CrashID=bp-93539980-6b52-441a-b599-81e802180224
assert_20180224090010_1.dmp[6019]: file ''/tmp/dumps/assert_20180224090010_1.dmp'', upload yes: ''CrashID=bp-93539980-6b52-441a-b599-81e802180224''
```
Any ideas what else to try? A Confirmation that it works for someone on 17.09 would be helpful, too.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0, NixOS, 17.09.3023.c882c4dd55e (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(user): `""`
 - channels(root): `"nixos-unstable-18.03pre127921.9b25b9347d9, nixos-17.09.3023.c882c4dd55e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35453
