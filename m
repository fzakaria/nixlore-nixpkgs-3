From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot update [unstable] due to build dependencies
Date: Fri, 22 May 2015 18:19:50 +0000
Message-ID: <7947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7947
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not quite sure where this comes from:

```
$ sudo nix-channel --update
$ sudo nixos-rebuild switch
# SOME LINES
*** Downloading 
‘https://cache.nixos.org/nar/1m4kw4hr06k782xz0xykl3mvvr6pn099kjkbzd3y7yf1zkqm3xw9.nar.xz’ to ‘/nix/store/h20i09jbp107rk0hwhf9kmkqwffkq2fs-gcc-wrapper-4.8.4’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  4136  100  4136    0     0   7822      0 --:--:-- --:--:-- --:--:--  7818

building path(s) ‘/nix/store/n10al76m3ad13hh0b1wm6n6xp5w8myla-daq-2.0.4.tar.gz’

++ echo fglrx-14.501.1003/amd-driver-installer-14.501.1003-x86.x86_64.run
+ run_file=fglrx-14.501.1003/amd-driver-installer-14.501.1003-x86.x86_64.run
+ sh fglrx-14.501.1003/amd-driver-installer-14.501.1003-x86.x86_64.run --extract .
Warning: target directory exists .
Verifying archive integrity...
trying http://www.snort.org/downloads/snort/daq-2.0.4.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
 All good.
Uncompressing AMD Catalyst(TM) Proprietary Driver-14.501.1003df: Warning: cannot read table of mounted file systems: No such file or directory
100 2192k  100 2192k    0     0   959k      0  0:00:02  0:00:02 --:--:--  959k

fetching path ‘/nix/store/khni5vkhrczfdwanfrpw5ixnsdsdc6i3-stdenv’...
......
*** Downloading ‘https://cache.nixos.org/nar/0j1ij4jc816hib9514jw6ard69xiw15c80rpaqx54skzrlfai2xv.nar.xz’ to ‘/nix/store/khni5vkhrczfdwanfrpw5ixnsdsdc6i3-stdenv’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  7352  100  7352    0     0  12945      0 --:--:-- --:--:-- --:--:-- 12966...........

fetching path ‘/nix/store/8f1kfc0xiyam32yx362w4f2mgzndyqfb-mariadb-10.0.18-lib’...
  1  931M    1 17.8M    0     0  1791k      0  0:08:52  0:00:10  0:08:42 2816k
*** Downloading ‘https://cache.nixos.org/nar/0ihbvqlnba4c4fiwh6k361qnj20ss60xj8fn9r01349b1xxkqi46.nar.xz’ to ‘/nix/store/8f1kfc0xiyam32yx362w4f2mgzndyqfb-mariadb-10.0.18-lib’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  3 98.3M    3 3620k    0     0   251k      0  0:06:39  0:00:14  0:06:25  219k........curl: (22) The requested URL returned error: 404 Not Found
error: cannot download daq-2.0.4.tar.gz from any mirror
builder for ‘/nix/store/rq38fv4p85xlcydhlvnfiqnclxkfx4vn-daq-2.0.4.tar.gz.drv’ failed with exit code 1
fetching path ‘/nix/store/1xxz5zckq78arcyahy53vmm8fkyq9hvz-postgresql-9.2.10’...
cannot build derivation ‘/nix/store/haqw9m20z64n080dhcrckrzy30iz92vm-daq-2.0.4.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/ahf9nw5vvlc2k042plvlf1q7q7pjm9xb-snort-2.9.7.2.drv’: 1 dependencies couldn't be built
killing process 21895
killing process 21983
killing process 21968
fetching path ‘/nix/store/f48ikgw3m5idzk366dw2lym61sp5pgvg-python-2.7.9’...
fetching path ‘/nix/store/dfa4a7zp8xkbgx3awjr1c2clc1zr3wnr-trousers-0.3.13’...
building path(s) ‘/nix/store/094x9zwjgrjmj728idqkv0g6xq82adnv-etc-file’
cannot build derivation ‘/nix/store/zc70spnbgkvqk92mp36cylzljj2fpy7i-system-path.drv’: 1 dependencies couldn't be built
killing process 24115
killing process 24107
killing process 21894
killing process 21897
building path(s) ‘/nix/store/0xawm017kzqvxlh6wawr5kg8ncfj578z-udev-path’
building path(s) ‘/nix/store/igm2ws512dqbwpy5h4pcjf8qvlj7zbqz-unit-alsa-store.service’
building path(s) ‘/nix/store/s804an7c69w8qkaqz1bjhid8r24wb7bl-unit-console-getty.service-disabled’
building path(s) ‘/nix/store/g5h1ss9mj837ak4z2c9mrz13404wv890-unit-container-getty-.service’
building path(s) ‘/nix/store/hhkdg72bmxqiqqsjvaj8w0yqqxqzxn6a-unit-cpufreq.service’
killing process 24117
killing process 24116
cannot build derivation ‘/nix/store/4xhz8lpcnn77qqiviplijwmpqv6dlyjc-nixos-15.06pre62649.f93a8ee.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/4xhz8lpcnn77qqiviplijwmpqv6dlyjc-nixos-15.06pre62649.f93a8ee.drv’ failed
```

Do you need any more information?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7947
