From: "aljones15" <aljones15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam no longer works
Date: Sun, 02 Dec 2018 13:48:29 +0000
Message-ID: <30599.c443508944@nixpkgs.nixlore.dev>
In-Reply-To: <30599@nixpkgs.nixlore.dev>
References: <30599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30599#issuecomment-443508944
X-GitHub-Login: aljones15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar issue:

steam
```
Running Steam on nixos 18.09.1228.a4c4cbb613c 64-bit
STEAM_RUNTIME has been set by the user to: /steamrt
Pins potentially out-of-date, rebuilding...
mkdir: cannot create directory ���/nix/store/b4ym1kr2s8j90li5gxqwnsk4czhwhzci-steam-fhs/steamrt/pinned_libs_32���: Read-only file system
mkdir: cannot create directory ���/nix/store/b4ym1kr2s8j90li5gxqwnsk4czhwhzci-steam-fhs/steamrt/pinned_libs_64���: Read-only file system
```
However:

105   hardware.opengl.driSupport32Bit = true;

is set to true with a nixos-rebuild switch
(how can I verify this is correct? )

I am using a default.nix instead of a full install i.e. a nix-shell
```
  1 with import <nixpkgs> { }; {
  2   steamEnv = stdenv.mkDerivation {
  3     name = "Steam";
  4     buildInputs = [steam];
  5     };
  6 }
```
~

update: might be out of disk space
```
[nix-shell:~/Programs/steam]$ df
Filesystem     1K-blocks     Used Available Use% Mounted on
devtmpfs          398260        0    398260   0% /dev
tmpfs            3982592    32228   3950364   1% /dev/shm
tmpfs            1991296     5436   1985860   1% /run
tmpfs            3982588      360   3982228   1% /run/wrappers
/dev/sda9      103081248 97714448    107536 100% /
tmpfs            3982588        0   3982588   0% /sys/fs/cgroup
/dev/sda8         204580   180528     24052  89% /boot
tmpfs             796516       24    796492   1% /run/user/1000
```
```
Installing breakpad exception handler for appid(steam)/version(1543346820)
Installing breakpad exception handler for appid(steam)/version(1543346820)
[2018-12-02 14:02:44] Startup - updater built Nov 26 2018 20:15:21
[2018-12-02 14:02:45] Verifying installation...
[2018-12-02 14:02:45] Unable to read and verify install manifest /home/liminal18/.local/share/Steam/package/steam_client_ubuntu12.installed
[2018-12-02 14:02:45] Verification complete
[2018-12-02 14:02:45] Downloading update...
[2018-12-02 14:02:45] Error: Steam needs 250MB of free disk space to update.
[2018-12-02 14:02:45] Error: Steam needs to be online to update. Please confirm your network connection and try again.
[2018-12-02 14:02:57] Shutdown
threadtools.cpp (3190) : Assertion Failed: Illegal termination of worker thread 'Thread(0x0x5797cd60/0x0xf49ccb'
Installing breakpad exception handler for appid(steam)/version(1543346820)
assert_20181202140258_4.dmp[6133]: Uploading dump (out-of-process)
/tmp/dumps/assert_20181202140258_4.dmp
threadtools.cpp (3190) : Assertion Failed: Illegal termination of worker thread 'Thread(0x0x5797cd60/0x0xf49ccb'
assert_20181202140258_4.dmp[6133]: Finished uploading minidump (out-of-process): success = yes
assert_20181202140258_4.dmp[6133]: response: CrashID=bp-28e34325-4923-46cf-b9b1-065472181202
assert_20181202140258_4.dmp[6133]: file ''/tmp/dumps/assert_20181202140258_4.dmp'', upload yes: ''CrashID=bp-28e34325-4923-46cf-b9b1-065472181202''

```
1. I am online
2. I do not appear to be entirely out of disk (I am able to install more stuff)

**solved: I really was out of disk space.**
