From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: -builder.sh: line 15: lib: unbound variable
Date: Thu, 14 Dec 2017 13:01:21 +0000
Message-ID: <32663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32663
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Trying to update Nixos Unstable Small:

```
created 211 symlinks in user environment
fetching path ‘/nix/store/2nxrhj6swbrsavyg682qqdwf2js36xvg-nixos-version’...
fetching path ‘/nix/store/pjpj5km75fz9xrbzd7875s5wl8z4vi05-virtinst-0.600.4’...
building path(s) ‘/nix/store/0c9wdykal6w3ykd7hm89n35jrgwl3gzn-gcj-6.4.0-info’, ‘/nix/store/7f97886vbg7jh27qdkrgzj7kslr9awwz-gcj-6.4.0-man’, ‘/nix/store/8mwzjhzw62q7vwlk63jrgk5zqmmzb3kx-gcj-6.4.0’

*** Downloading ‘https://cache.nixos.org/nar/0fpa6w4i03561rjdgyzh1aa4ibg150s60p3ga94qdi6bix0vqhq9.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/pjpj5km75fz9xrbzd7875s5wl8z4vi05-virtinst-0.600.4’...

*** Downloading ‘https://cache.nixos.org/nar/14pfns1wdwcjgrc1vdx2w3h9niyxyg2nm1x170vg15mhmg87v4mj.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/2nxrhj6swbrsavyg682qqdwf2js36xvg-nixos-version’...
kernel version is 4.14.5
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   384  100   384    0     0    384      0  0:00:01 --:--:--  0:00:01  4571

building path(s) ‘/nix/store/mv6kyfsm5gx4lzz4mars0fw5v506y7nw-skypeforlinux_8.11.0.4_amd64.deb’
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
trying https://repo.skype.com/deb/pool/main/s/skypeforlinux/skypeforlinux_8.11.0.4_amd64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  398k  100  398k    0     0   398k      0  0:00:01  0:00:01 --:--:--  245k

building path(s) ‘/nix/store/9k1jxjp9n2bc82hg4c6488ri82zzynw8-source’

trying https://fpdownload.adobe.com/pub/flashplayer/pdc/28.0.0.126/flash_player_ppapi_linux.x86_64.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 9242k  100 9242k    0     0  9242k      0  0:00:01 --:--:--  0:00:01 27.1M
unpacking source archive /tmp/nix-build-source.drv-0/flash_player_ppapi_linux.x86_64.tar.gz
/nix/store/1xdd6iwiwyvf8qnbq6x5gvyw72vqnzy6-builder.sh: line 15: lib: unbound variable
builder for ‘/nix/store/bckzkszfckbyx7jd89r3qlf0glay3y39-gcj-6.4.0.drv’ failed with exit code 1
fetching path ‘/nix/store/39rssmi041hs8zi1r2cav938wj4gzhzk-virt-manager-1.4.3’...
cannot build derivation ‘/nix/store/wpygqn7qxvdz1j88310xvh2nsvfgy4bl-pdftk-2.02.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/2l7plcxmgnp5a3l10cq2zdi99ffjb251-sshd_config’
building path(s) ‘/nix/store/ijcjhw5cn5fg1z4bf43ynkk5nh863nrm-stopResilver’
killing process 1309
cannot build derivation ‘/nix/store/lbcqhviappivsf0caz2yh0fmra0i2djf-system-path.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/l06d6shzc4y01dk6r5l55ksbmpy84q16-torrc’
building path(s) ‘/nix/store/cnxghzq397ms80yf7j9qi9ahn809b257-udev-rules’
building path(s) ‘/nix/store/7j7nm219hrkniy115gqgly92hza6vkra-unit-libvirt-guests.service’
building path(s) ‘/nix/store/sqgyqv1qncyq1dqhfznv25kl708p3dqk-unit-nix-optimise.service’
cannot build derivation ‘/nix/store/ks8hhwnbb5bv7crl5q4fjk45nahihrkl-nixos-system-subi-18.03pre122705.9b15ef1fc0a.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/ks8hhwnbb5bv7crl5q4fjk45nahihrkl-nixos-system-subi-18.03pre122705.9b15ef1fc0a.drv’ failed
```

### Steps to reproduce

it has been happened for the last few days....

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.4, NixOS, 18.03pre122192.b00f806ed0b (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(hyper): `"nixos-18.03pre118346.5f8bbb96f8"`
 - channels(root): `"nixos-18.03pre122705.9b15ef1fc0a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32663
