From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: can't open files from gvfs mount
Date: Mon, 12 Nov 2018 00:00:27 +0000
Message-ID: <50254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50254
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I can't open files from gvfs mount with several programs.

VLC:

```
[davidak@X230:~]$ vlc
VLC media player 3.0.4 Vetinari (revision 3.0.4-0-gf615db6332)
[0000000001e6f690] main libvlc: Running vlc with the default interface. Use 'cvlc' to use vlc without interface.
[0000000001efc5d0] main playlist: playlist is empty
[00007f98f40018b0] filesystem stream error: cannot open file /run/user/1000/gvfs/smb-share:server=nas.lan,share=media/Video/Youtube/macorpc-furiabeauj-ipod.mp4 (No such file or directory)
[00007fd4040018d0] filesystem stream error: cannot open file /run/user/1000/gvfs/smb-share:server=nas.lan,share=media/Audio/Musik/Best of Chiptune January 2016.mp3 (No such file or directory)
```

gnome-mpv:
![screenshot from 2018-11-12 00-45-45](https://user-images.githubusercontent.com/91113/48319954-6e5b1f00-e614-11e8-9d9b-4ac66259c1ea.png)

When i drag and drop the file from GNOME Files app to pantheon-terminal, i get this path, but it is not accessible.

```
[davidak@X230:~]$ xdg-open '/run/user/1000/gvfs/smb-share:server=nas.lan,share=media/TMP/ToData/70-640.pdf' 
xdg-open: file '/run/user/1000/gvfs/smb-share:server=nas.lan,share=media/TMP/ToData/70-640.pdf' does not exist

[davidak@X230:~]$ ls '/run/user/1000/gvfs/smb-share:server=nas.lan,share=media/TMP/ToData/70-640.pdf'
ls: cannot access '/run/user/1000/gvfs/smb-share:server=nas.lan,share=media/TMP/ToData/70-640.pdf': No such file or directory

[davidak@X230:~]$ ls -la '/run/user/1000/gvfs/'
total 0
dr-x------  2 davidak users   0 20. Okt 01:30 .
drwx------ 10 davidak users 240 12. Nov 00:23 ..
```

When i copy the file to my local disk i can open it.

### Steps to reproduce

see above 

## Technical details

I'm using GNOME3 as DE, see complete config at https://github.com/davidak/nixos-config/blob/master/machines/thinkpad_X230/configuration.nix

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.76, NixOS, 18.09.932.09195057114 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(davidak): `""`
 - channels(root): `"nixos-18.09.932.09195057114, nixos-hardware, nixos-unstable-19.03pre155751.45a419ab5a2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50254
