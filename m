From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Volume control with media keys not working for regular user account.
Date: Fri, 24 Mar 2017 20:14:48 +0000
Message-ID: <24297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24297
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

As per the title, relevant portion of my /etc/nixos/configuration.nix:

```
  hardware.pulseaudio.enable = true;
  sound.mediaKeys = {
    enable = true;
    volumeStep = "5%";
  };
  services.actkbd = {
      enable = true;
      bindings = [
        # "Mute" media key
        { keys = [ 121 ]; events = [ "key" ]; command = "${pkgs.alsaUtils}/bin/amixer -q set Master toggle"; }

        # "Lower Volume" media key
        { keys = [ 122 ]; events = [ "key" "rep" ]; command = "${pkgs.alsaUtils}/bin/amixer -q set Master ${config.sound.mediaKeys.volumeStep}- unmute"; }

        # "Raise Volume" media key
        { keys = [ 123 ]; events = [ "key" "rep" ]; command = "${pkgs.alsaUtils}/bin/amixer -q set Master ${config.sound.mediaKeys.volumeStep}+ unmute"; }

      ];
  };
```
I had to remap the bindings as the defaults don't seem to match the keycodes on my laptop.

Stracing actk daemon shows it registering key presses and invoking the commands however it seems that amixer tries to connect to the pulseaudio deamon of root user rather the one spawned for my user's account, abbreviated output below:

```
...
15669 execve("/bin/sh", ["sh", "-c", "/nix/store/0ypf142hl80ck2hqpdlmzm0hpk6jr004-alsa-utils-1.1.0/bin/amixer -q set Master toggle"], [/* 5 vars */]) = 0
...
15669 open("/root/.pulse/client.conf", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
15669 open("/root/.config/pulse/client.conf", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
15669 open("/etc/pulse/client.conf", O_RDONLY|O_CLOEXEC) = 8
...
15669 open("/root/.config/pulse", O_RDONLY|O_NOCTTY|O_NOFOLLOW|O_CLOEXEC) = 9
...
15669 readlink("/root/.config/pulse/408420942f8e44ff92b2caf19dc075b1-runtime", "/tmp/pulse-PKdhtXMmr18n", 99) = 23
15669 lstat("/root", {st_mode=S_IFDIR|0700, st_size=4096, ...}) = 0
15669 lstat("/root/.config", {st_mode=S_IFDIR|0700, st_size=4096, ...}) = 0
15669 lstat("/root/.config/pulse", {st_mode=S_IFDIR|0700, st_size=4096, ...}) = 0
15669 lstat("/root/.config/pulse/408420942f8e44ff92b2caf19dc075b1-runtime", {st_mode=S_IFLNK|0777, st_size=23, ...}) = 0
15669 readlink("/root/.config/pulse/408420942f8e44ff92b2caf19dc075b1-runtime", "/tmp/pulse-PKdhtXMmr18n", 4095) = 23
15669 lstat("/tmp", {st_mode=S_IFDIR|S_ISVTX|0777, st_size=4096, ...}) = 0
15669 lstat("/tmp/pulse-PKdhtXMmr18n", {st_mode=S_IFDIR|0700, st_size=4096, ...}) = 0
15669 getuid()                          = 0
15669 socket(AF_UNIX, SOCK_STREAM|SOCK_CLOEXEC, 0) = 9
15669 fcntl(9, F_GETFD)                 = 0x1 (flags FD_CLOEXEC)
15669 setsockopt(9, SOL_SOCKET, SO_PRIORITY, [6], 4) = 0
15669 fcntl(9, F_GETFL)                 = 0x2 (flags O_RDWR)
15669 fcntl(9, F_SETFL, O_RDWR|O_NONBLOCK) = 0
15669 connect(9, {sa_family=AF_UNIX, sun_path="/tmp/pulse-PKdhtXMmr18n/native"}, 110) = -1 ENOENT (No such file or directory)
15669 close(9)                          = 0
15669 socket(AF_UNIX, SOCK_STREAM|SOCK_CLOEXEC, 0) = 9
15669 fcntl(9, F_GETFD)                 = 0x1 (flags FD_CLOEXEC)
15669 setsockopt(9, SOL_SOCKET, SO_PRIORITY, [6], 4) = 0
15669 fcntl(9, F_GETFL)                 = 0x2 (flags O_RDWR)
15669 fcntl(9, F_SETFL, O_RDWR|O_NONBLOCK) = 0
15669 connect(9, {sa_family=AF_UNIX, sun_path="/var/run/pulse/native"}, 110) = -1 ENOENT (No such file or directory)
15669 close(9)                          = 0
15669 write(5, "x", 1)                  = 1
15669 write(2, "ALSA lib pulse.c:243:(pulse_connect) ", 37) = 37
15669 write(2, "PulseAudio: Unable to connect: Connection refused\n", 50) = 50
```
I guess this makes sense given actk runs as root user. Are there any known workarounds or perhaps there is something wrong with my configuration?

## Technical details

* System: 16.09.git.f07d358 (Flounder)
* Nix version: nix-env (Nix) 1.11.7
* Nixpkgs version: "16.09.1836.067e66a"  with https://github.com/NixOS/nixpkgs/pull/21538 cherry-picked into my local branch

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24297
