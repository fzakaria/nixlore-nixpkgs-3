From: "bsoudan" <bsoudan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update from 16.03 to 16.09, problems with /var/setuid-wrappers
Date: Tue, 25 Oct 2016 15:37:53 +0000
Message-ID: <19862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19862
X-GitHub-Login: bsoudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I just ran an update from 16.03 to 16.09, and at the end of the update, I noticed this:

```
umount: /var/setuid-wrappers: target is busy
        (In some cases useful info about processes that
         use the device is found by lsof(8) or fuser(1).)
rm: cannot remove '/var/setuid-wrappers': Device or resource busy
```

Then, in another window, tried a sudo operation but received:

```
sudo: /run/current-system/sw/bin/sudo must be owned by uid 0 and have the setuid bit set
```

I poked around a bit, and /var/setuid-wrappers looked a bit wacky, it looked like there were too many levels, as if a symlink operation went bad:

```
[root@bsoudan-linux:/home/bsoudan]# cd /var/setuid-wrappers/

[root@bsoudan-linux:/var/setuid-wrappers]# ls -al
total 4
drwxr-xr-x 2 root root   60 Oct 25 11:22 .
drwxr-xr-x 8 root root 4096 Oct 10 10:25 ..
lrwxrwxrwx 1 root root   51 Oct 25 11:22 setuid-wrappers.AvZKKe7ojo -> /run/setuid-wrapper-dirs/setuid-wrappers.AvZKKe7ojo

[root@bsoudan-linux:/var/setuid-wrappers]# cd setuid-wrappers.AvZKKe7ojo/

[root@bsoudan-linux:/var/setuid-wrappers/setuid-wrappers.AvZKKe7ojo]# ls -al
total 260
drwxr-xr-x 2 root root         560 Oct 25 11:22 .
drwxr-xr-x 3 root root          60 Oct 25 11:22 ..
-r-s--x--x 1 root root       12856 Oct 25 11:22 chfn
-rw-r--r-- 1 root root          65 Oct 25 11:22 chfn.real
-r-sr-x--- 1 root messagebus 12856 Oct 25 11:22 dbus-daemon-launch-helper
-rw-r--r-- 1 root root          90 Oct 25 11:22 dbus-daemon-launch-helper.real
-r-s--x--x 1 root root       12856 Oct 25 11:22 fusermount
-rw-r--r-- 1 root root          69 Oct 25 11:22 fusermount.real
-r-s--x--x 1 root root       12856 Oct 25 11:22 newgidmap
-rw-r--r-- 1 root root          70 Oct 25 11:22 newgidmap.real
-r-s--x--x 1 root root       12856 Oct 25 11:22 newuidmap
-rw-r--r-- 1 root root          70 Oct 25 11:22 newuidmap.real
-r-s--x--x 1 root root       12856 Oct 25 11:22 ping
-r-s--x--x 1 root root       12856 Oct 25 11:22 ping6
-rw-r--r-- 1 root root          70 Oct 25 11:22 ping6.real
-rw-r--r-- 1 root root          69 Oct 25 11:22 ping.real
-r-s--x--x 1 root root       12856 Oct 25 11:22 pkexec
-rw-r--r-- 1 root root          71 Oct 25 11:22 pkexec.real
-r-s--x--x 1 root root       12856 Oct 25 11:22 polkit-agent-helper-1
-rw-r--r-- 1 root root          91 Oct 25 11:22 polkit-agent-helper-1.real
-r-s--x--x 1 root root       12856 Oct 25 11:22 su
-r-s--x--x 1 root root       12856 Oct 25 11:22 sudo
-r-s--x--x 1 root root       12856 Oct 25 11:22 sudoedit
-rw-r--r-- 1 root root          66 Oct 25 11:22 sudoedit.real
-rw-r--r-- 1 root root          66 Oct 25 11:22 sudo.real
-rw-r--r-- 1 root root          66 Oct 25 11:22 su.real
-r-s--x--x 1 root nogroup    12856 Oct 25 11:22 unix_chkpwd
-rw-r--r-- 1 root root          81 Oct 25 11:22 unix_chkpwd.real
```

I tried running another 'nixos-rebuild switch' operation, and that appeared to fix everything.  No errors this time:

```
[root@bsoudan-linux:/run/setuid-wrapper-dirs/setuid-wrappers.AvZKKe7ojo]# nixos-rebuild switch
building Nix...
building the system configuration...
activating the configuration...
setting up /etc...

[bsoudan@bsoudan-linux:~]$ cd /var/setuid-wrappers

[bsoudan@bsoudan-linux:/var/setuid-wrappers]$ ls -al
total 260
drwxr-xr-x 2 root root         560 Oct 25 11:26 .
drwxr-xr-x 4 root root          80 Oct 25 11:26 ..
-r-s--x--x 1 root root       12856 Oct 25 11:26 chfn
-rw-r--r-- 1 root root          65 Oct 25 11:26 chfn.real
-r-sr-x--- 1 root messagebus 12856 Oct 25 11:26 dbus-daemon-launch-helper
-rw-r--r-- 1 root root          90 Oct 25 11:26 dbus-daemon-launch-helper.real
-r-s--x--x 1 root root       12856 Oct 25 11:26 fusermount
-rw-r--r-- 1 root root          69 Oct 25 11:26 fusermount.real
-r-s--x--x 1 root root       12856 Oct 25 11:26 newgidmap
-rw-r--r-- 1 root root          70 Oct 25 11:26 newgidmap.real
-r-s--x--x 1 root root       12856 Oct 25 11:26 newuidmap
-rw-r--r-- 1 root root          70 Oct 25 11:26 newuidmap.real
-r-s--x--x 1 root root       12856 Oct 25 11:26 ping
-r-s--x--x 1 root root       12856 Oct 25 11:26 ping6
-rw-r--r-- 1 root root          70 Oct 25 11:26 ping6.real
-rw-r--r-- 1 root root          69 Oct 25 11:26 ping.real
-r-s--x--x 1 root root       12856 Oct 25 11:26 pkexec
-rw-r--r-- 1 root root          71 Oct 25 11:26 pkexec.real
-r-s--x--x 1 root root       12856 Oct 25 11:26 polkit-agent-helper-1
-rw-r--r-- 1 root root          91 Oct 25 11:26 polkit-agent-helper-1.real
-r-s--x--x 1 root root       12856 Oct 25 11:26 su
-r-s--x--x 1 root root       12856 Oct 25 11:26 sudo
-r-s--x--x 1 root root       12856 Oct 25 11:26 sudoedit
-rw-r--r-- 1 root root          66 Oct 25 11:26 sudoedit.real
-rw-r--r-- 1 root root          66 Oct 25 11:26 sudo.real
-rw-r--r-- 1 root root          66 Oct 25 11:26 su.real
-r-s--x--x 1 root nogroup    12856 Oct 25 11:26 unix_chkpwd
-rw-r--r-- 1 root root          81 Oct 25 11:26 unix_chkpwd.real
```

  I'm worried though if I would have rebooted my system would have been foobar'd, even if I booted into an old system.
- System:

```
[bsoudan@bsoudan-linux:~]$ /run/booted-system/sw/bin/nixos-version 
16.03.1242.c5cbda2 (Emu)

[bsoudan@bsoudan-linux:~]$ /run/current-system/sw/bin/nixos-version 
16.09.824.e4fb65a (Flounder)
```
- Nix version:

```
[bsoudan@bsoudan-linux:~]$ /run/current-system/sw/bin/nix-env --version
nix-env (Nix) 1.11.4

[bsoudan@bsoudan-linux:~]$ /run/booted-system/sw/bin/nix-env --version
nix-env (Nix) 1.11.2
```
- Nixpkgs version: "16.09.824.e4fb65a

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19862
