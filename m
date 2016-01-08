From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_error:_=E2=80=98/nix/var/nix/profiles/per-user/username?= =?utf-8?q?=E2=80=99_is_not_a_symlink?=
Date: Fri, 08 Jan 2016 21:35:49 +0000
Message-ID: <12244.c170134648@nixpkgs.nixlore.dev>
In-Reply-To: <12244@nixpkgs.nixlore.dev>
References: <12244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12244#issuecomment-170134648
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[root@toadman:~]# ls -al /nix/var/nix/profiles/
total 20
drwxr-xr-x  3 root root 4096 Jan  8 11:58 .
drwxr-xr-x 10 root root 4096 Jan  8 02:00 ..
lrwxrwxrwx  1 root root   15 Jan  8 11:46 default -> default-23-link
lrwxrwxrwx  1 root root   60 Jan  8 11:46 default-23-link -> /nix/store/ix5a0dpc4fhgj6a4z1xjsw4lh82pc87c-user-environment
drwxrwxrwt  4 root root 4096 Oct  6 22:00 per-user
lrwxrwxrwx  1 root root   15 Jan  8 11:58 system -> system-121-link
lrwxrwxrwx  1 root root   67 Jan  8 01:03 system-121-link -> /nix/store/5h0zaxg57kw6018fa3rzrxr073h7pm7y-nixos-15.09.897.aa2d714

[root@toadman:~]# ls -al /nix/var/nix/profiles/per-user/*
/nix/var/nix/profiles/per-user/mog:
total 16
drwxr-xr-x 2 mog  users 4096 Jan  8 11:58 .
drwxrwxrwt 4 root root  4096 Oct  6 22:00 ..
lrwxrwxrwx 1 mog  users   15 Nov 16 16:57 channels -> channels-1-link
lrwxrwxrwx 1 mog  users   60 Oct  8 01:25 channels-1-link -> /nix/store/0fw4wpbrgix115lh93ahfik2r0hvv7n0-user-environment
lrwxrwxrwx 1 mog  users   16 Jan  8 01:10 profile -> profile-315-link
lrwxrwxrwx 1 mog  users   60 Jan  8 01:10 profile-315-link -> /nix/store/syd1hxyi2dnlixfjnq73my8074sn22js-user-environment

/nix/var/nix/profiles/per-user/root:
total 12
drwxr-xr-x 2 root root 4096 Jan  8 11:58 .
drwxrwxrwt 4 root root 4096 Oct  6 22:00 ..
lrwxrwxrwx 1 root root   16 Jan  7 19:44 channels -> channels-10-link
lrwxrwxrwx 1 root root   60 Jan  7 18:58 channels-10-link -> /nix/store/c0gly74hwzncahn2jk2k4mi5blrfm39g-user-environment

[root@toadman:~]# ls -al ~/.nix*
-rw-r--r-- 1 root root   45 Oct  6 21:16 /root/.nix-channels
lrwxrwxrwx 1 root root   29 Oct  6 21:16 /root/.nix-profile -> /nix/var/nix/profiles/default

/root/.nix-defexpr:
total 8
drwx------  2 root root 4096 Jan  7 19:44 .
drwx------ 11 root root 4096 Jan  8 02:00 ..
lrwxrwxrwx  1 root root   44 Jan  7 19:44 channels -> /nix/var/nix/profiles/per-user/root/channels



[root@toadman:~]# ls -al ~mog/.nix*
lrwxrwxrwx 1 mog users   42 Oct  6 22:00 /home/mog/.nix-profile -> /nix/var/nix/profiles/per-user/mog/profile

/home/mog/.nix-defexpr:
total 20
drwxr-xr-x  2 mog users  4096 Nov 16 16:57 .
drwxr-x--- 60 mog users 12288 Jan  8 15:59 ..
lrwxrwxrwx  1 mog users    43 Nov 16 16:57 channels -> /nix/var/nix/profiles/per-user/mog/channels
lrwxrwxrwx  1 mog users    44 Oct  6 22:00 channels_root -> /nix/var/nix/profiles/per-user/root/channels
-rw-r--r--  1 mog users    91 Oct  6 23:11 mplayer.nix

/home/mog/.nixpkgs:
total 20
drwxr-xr-x  2 mog users  4096 Dec 24 20:07 .
drwxr-x--- 60 mog users 12288 Jan  8 15:59 ..
-rw-r--r--  1 mog users   283 Oct 23 12:02 config.nix
```
