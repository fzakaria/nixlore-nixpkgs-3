From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to rollback to 16.09
Date: Mon, 27 Mar 2017 05:33:36 +0000
Message-ID: <24375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24375
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm trying to rollback to previous working configuration, e.g. nixos-16.09.
I'm booted from an old configuration
```
# ls -l /run/booted-system
lrwxrwxrwx 1 root root 80 Mar 27 08:06 /run/booted-system -> /nix/store/5y0ypnyz6mrh95a71qk82kx5cwxfy1dl-nixos-system-nixos-16.09.773.b8ede35
# ls -l /nix/var/nix/profiles/system{,-85-link}
lrwxrwxrwx 1 root root 14 Mar 27 08:25 /nix/var/nix/profiles/system -> system-85-link
lrwxrwxrwx 1 root root 83 Mar 27 07:38 /nix/var/nix/profiles/system-85-link -> /nix/store/mnihc51ypnrbp18x8dflfpzlnbvw6j35-nixos-system-nixos-17.03beta716.ab10788
```
I've set channels as:
```
# nix-channel --list
nixos https://nixos.org/channels/nixos-16.09
nixos-16.09 https://nixos.org/channels/nixos-16.09
```
I do rebuild
```
# nixos-rebuild boot
building Nix...
building the system configuration...
updating GRUB 2 menu...
#
```
But default configuration didn't change! Neither did GRUB config change:
```
# ls -l /nix/var/nix/profiles/ | grep system
lrwxrwxrwx 1 root root   14 Mar 27 08:25 system -> system-85-link
lrwxrwxrwx 1 root root   80 Jan 22 11:31 system-63-link -> /nix/store/zwm5n8hsidd7md4d895xfpwpwq3ww3p2-nixos-system-nixos-16.09.773.b8ede35
lrwxrwxrwx 1 root root   80 Jan 27 03:57 system-64-link -> /nix/store/5y0ypnyz6mrh95a71qk82kx5cwxfy1dl-nixos-system-nixos-16.09.773.b8ede35
lrwxrwxrwx 1 root root   83 Mar 21 15:11 system-65-link -> /nix/store/vybgkf5y22wkaq4z47cag8f24nccwkpf-nixos-system-nixos-17.03beta542.5e4b43d
lrwxrwxrwx 1 root root   83 Mar 25 12:05 system-66-link -> /nix/store/hmww2pks2yykyp14dfdqlmdilyvj8bj1-nixos-system-nixos-17.03beta542.5e4b43d
lrwxrwxrwx 1 root root   83 Mar 25 12:11 system-67-link -> /nix/store/7xrqlp9xwkprbzg931jfdfj64i8c1qf0-nixos-system-nixos-17.03beta542.5e4b43d
lrwxrwxrwx 1 root root   83 Mar 25 12:33 system-68-link -> /nix/store/c3ac4bczdgq6n3w89rqlik2a5syvhh4b-nixos-system-nixos-17.03beta542.5e4b43d
lrwxrwxrwx 1 root root   83 Mar 25 12:38 system-69-link -> /nix/store/agzkcs7q2qqp0gazylz1lb2za79mwxk0-nixos-system-nixos-17.03beta542.5e4b43d
lrwxrwxrwx 1 root root   83 Mar 25 12:52 system-70-link -> /nix/store/0pd2mpc2ijxa23nzmvwj30a53zn1k071-nixos-system-nixos-17.03beta542.5e4b43d
lrwxrwxrwx 1 root root   83 Mar 25 13:01 system-71-link -> /nix/store/iq886rc7yp866nizkym741360vhpryzv-nixos-system-nixos-17.03beta542.5e4b43d
lrwxrwxrwx 1 root root   83 Mar 25 13:22 system-72-link -> /nix/store/la0li94c8wsrlq60wyxq1rkxg5v7vhlj-nixos-system-nixos-17.03beta542.5e4b43d
lrwxrwxrwx 1 root root   83 Mar 25 13:54 system-73-link -> /nix/store/c24s4glzhl0k8l1sfz2rwz0gj5h7n5fy-nixos-system-nixos-17.03beta542.5e4b43d
lrwxrwxrwx 1 root root   83 Mar 25 13:57 system-74-link -> /nix/store/5wxs7vhffq9swlzgi4ijymssk5r8c99j-nixos-system-nixos-17.03beta542.5e4b43d
lrwxrwxrwx 1 root root   83 Mar 25 13:58 system-75-link -> /nix/store/3dibz64x8v886chns9krpdp5cwmcwidk-nixos-system-nixos-17.03beta542.5e4b43d
lrwxrwxrwx 1 root root   83 Mar 25 14:49 system-76-link -> /nix/store/klcd40ql5wg088bgm35ckh1jb4i9l81g-nixos-system-nixos-17.03beta542.5e4b43d
lrwxrwxrwx 1 root root   83 Mar 25 14:54 system-77-link -> /nix/store/d2w7l5819nrn38xkbzzd5hnzpkjr5wxi-nixos-system-nixos-17.03beta542.5e4b43d
lrwxrwxrwx 1 root root   83 Mar 25 15:02 system-78-link -> /nix/store/igsmn9i8xyrywna73cwkw1dwx0fkplnr-nixos-system-nixos-17.03beta542.5e4b43d
lrwxrwxrwx 1 root root   83 Mar 25 15:03 system-79-link -> /nix/store/6fcdwq0dcn2v94zzz30lgkvfkpq6a9xx-nixos-system-nixos-17.03beta542.5e4b43d
lrwxrwxrwx 1 root root   83 Mar 25 15:10 system-80-link -> /nix/store/3wib7j5dbl5nljlp82c8gnm0dpr7gqws-nixos-system-nixos-17.03beta542.5e4b43d
lrwxrwxrwx 1 root root   83 Mar 25 15:13 system-81-link -> /nix/store/h4vrk5aqv6xmdwriy3jzn3f14fapch6f-nixos-system-nixos-17.03beta542.5e4b43d
lrwxrwxrwx 1 root root   83 Mar 25 15:30 system-82-link -> /nix/store/174fcvib6wq9dwjlmp5sskign8z7y4q6-nixos-system-nixos-17.03beta542.5e4b43d
lrwxrwxrwx 1 root root   83 Mar 27 07:25 system-83-link -> /nix/store/dmj9b6mrqy4idqa13zs8ayg92zl3s7mm-nixos-system-nixos-17.03beta716.ab10788
lrwxrwxrwx 1 root root   83 Mar 27 07:37 system-84-link -> /nix/store/n2rvks6nv0fp39azjfzcpic661m3a9mi-nixos-system-nixos-17.03beta716.ab10788
lrwxrwxrwx 1 root root   83 Mar 27 07:38 system-85-link -> /nix/store/mnihc51ypnrbp18x8dflfpzlnbvw6j35-nixos-system-nixos-17.03beta716.ab10788

# grep Default -A5 /boot/grub/grub.cfg 
menuentry "NixOS - Default" {
search --set=drive1 --fs-uuid 054ee5dd-b0e8-427f-9763-019300ea87b7
search --set=drive2 --fs-uuid 054ee5dd-b0e8-427f-9763-019300ea87b7
  linux ($drive2)/nix/store/vx1ay71fandj38vd0qc8d12d6r6ij0ay-linux-4.9.17/bzImage systemConfig=/nix/store/mnihc51ypnrbp18x8dflfpzlnbvw6j35-nixos-system-nixos-17.03beta716.ab10788 init=/nix/store/mnihc51ypnrbp18x8dflfpzlnbvw6j35-nixos-system-nixos-17.03beta716.ab10788/init loglevel=4 quiet splash
  initrd ($drive2)/nix/store/0xy8rlj8j8ny7i7qvvv2r32jq6x0rlyg-initrd/initrd
}
```

Note that I didn't do `switch` - it hangs on activation!

## Technical details

* System: see above

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24375
