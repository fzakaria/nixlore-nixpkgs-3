From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sudden onset of cache.nixos errors (curl 22: HTTP 503, 500)
Date: Thu, 14 Sep 2017 19:44:22 +0000
Message-ID: <29391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29391
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

As far as I know, I haven't done anything to change the networking behavior or certs in the host OS (Ubuntu 16.04 in docker), nor have I done anything to change the nix configuration that should affect this.
```
fetching path ‘/nix/store/sn9i2ri19cfgydcqmq2dykwfxhh6fs3s-gmp-6.1.2-dev’...

*** Downloading ‘https://cache.nixos.org/nar/1z509ih4dwrhxnhwairrq5xmldh782iv10jy5zclcjryrhvj8hg0.nar.xz’ to ‘/nix/store/sn9i2ri19cfgydcqmq2dykwfxhh6fs3s-gmp-6.1.2-dev’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:--  1:11:35 --:--:--     0
curl: (22) The requested URL returned error: 503 
/nix/store/vkbh4xbgxvx3v9813d4kdwv8ggwrp038-xz-5.2.2-bin/bin/xz: (stdin): File format not recognized
error: unexpected end-of-file
download of ‘https://cache.nixos.org/nar/1z509ih4dwrhxnhwairrq5xmldh782iv10jy5zclcjryrhvj8hg0.nar.xz’ failed: No such file or directory
could not download ‘/nix/store/sn9i2ri19cfgydcqmq2dykwfxhh6fs3s-gmp-6.1.2-dev’ from any binary cache
fetching path ‘/nix/store/sn9i2ri19cfgydcqmq2dykwfxhh6fs3s-gmp-6.1.2-dev’ failed with exit code 1
fetching path ‘/nix/store/9vd9zwmwqc3qfddnkw18lhq7dg79dkz6-gnumake-4.2.1’...
```
And another random excerpt:
```
fetching path ‘/nix/store/zcydab3kycyi05gkb4z9467gk065l8iv-libxcb-1.12’...

*** Downloading ‘https://cache.nixos.org/nar/10na9qa0ign0wqpmfl56v5m0l6kf43b9gpvsf7wf6zzhxv8627zv.nar.xz’ to ‘/nix/store/zcydab3kycyi05gkb4z9467gk065l8iv-libxcb-1.12’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  164k  100  164k    0     0   164k      0  0:00:01 --:--:--  0:00:01 2493k

fetching path ‘/nix/store/wm0xp7xg85gd4y2i5yi04q00101928a3-libxshmfence-1.2’...
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/gcyri0xa8i9ak577ffw4ki2mppf8pwiy.narinfo’ (Curl error 22)
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/11kd40mhwaa3h7qpxh6aqnr8f7hzv2wa.narinfo’ (Curl error 22)
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/7nf9pn185icxwkdr2sn0flm5pm2xfkq9.narinfo’ (Curl error 22)
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/si678k9zmsa3mmhm3yhyhg8m4v2c4qmx.narinfo’ (Curl error 22)
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/sg8rhlzal732iw7l2h6sr0b43r32r73y.narinfo’ (Curl error 22)
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/q0zb827ds07wcxzzkp1z297ggpjkap9l.narinfo’ (Curl error 22)
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/2l475lvsg7z05yf7hwl0iialai8cx4xq.narinfo’ (Curl error 22)
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/x0hp85b3szw06m2icrbbb20254z70a3f.narinfo’ (Curl error 22)

*** Downloading ‘https://cache.nixos.org/nar/0h70djqggf8frlyggapc2ilyr8sszlyr14ngalihn11mam87r473.nar.xz’ to ‘/nix/store/wm0xp7xg85gd4y2i5yi04q00101928a3-libxshmfence-1.2’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  3260    0  3260    0     0      0      0 --:--:--  1:11:35 --:--:-- 61509

fetching path ‘/nix/store/sm8d452ccbdz3x7zg0s9j7kmbc8vwppz-libX11-1.6.5’...

*** Downloading ‘https://cache.nixos.org/nar/09v7j0gnh9aksz2a18s2gssn9n2y33mdp5l4jh4pm1gkabi5znw2.nar.xz’ to ‘/nix/store/sm8d452ccbdz3x7zg0s9j7kmbc8vwppz-libX11-1.6.5’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  649k  100  649k    0     0   649k      0  0:00:01 --:--:--  0:00:01 5958k

fetching path ‘/nix/store/djf171kmvws6891q2nzd2icdjd5bgj4r-libXdmcp-1.1.2.tar.bz2’...
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/566v6383b3a6k5sbrvjaw423z8yv5i1i.narinfo’ (Curl error 22)
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/q7lxf53qhak5ynf2rnxc2hwd382y8zgd.narinfo’ (Curl error 22)
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/ib1xsm0n2ncx9jxkhsyn57rhwrd4c44f.narinfo’ (Curl error 22)
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/v7q7xm3pv6xvs7hds4kl2pjd9q8v3bqv.narinfo’ (Curl error 22)
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/55538yli04jdvpp37c5lvgv89958m8nq.narinfo’ (Curl error 22)

*** Downloading ‘https://cache.nixos.org/nar/1y2253xk411q7fjfbk1ncbsqlpm7wcjsl47kj9crm6v3496d04jg.nar.xz’ to ‘/nix/store/djf171kmvws6891q2nzd2icdjd5bgj4r-libXdmcp-1.1.2.tar.bz2’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 503 
/nix/store/vkbh4xbgxvx3v9813d4kdwv8ggwrp038-xz-5.2.2-bin/bin/xz: (stdin): File format not recognized
error: unexpected end-of-file
download of ‘https://cache.nixos.org/nar/1y2253xk411q7fjfbk1ncbsqlpm7wcjsl47kj9crm6v3496d04jg.nar.xz’ failed: No such file or directory
could not download ‘/nix/store/djf171kmvws6891q2nzd2icdjd5bgj4r-libXdmcp-1.1.2.tar.bz2’ from any binary cache

```
### Steps to reproduce

In brief:

`nix-env -if scala-default.nix`

I'm going to try adding ` --fallback` to see if I can at least keep going, but that is obviously undesirable.

In full:

1. Have a system with Docker
2. Clone from [this commit](https://github.com/CornellCAC/docker-nix-intellij/tree/da346324e666739c1a016e423500c7b640a80920)
3. `source build.sh`
4. `idea.sh`

## Technical details
* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
```
[nix-shell:~]$ cat /etc/lsb-release 
DISTRIB_ID=Ubuntu
DISTRIB_RELEASE=16.04
DISTRIB_CODENAME=xenial
DISTRIB_DESCRIPTION="Ubuntu 16.04.3 LTS"
```
* Nix version: (run `nix-env --version`)
```
[nix-shell:~]$ nix-env --version
nix-env (Nix) 1.11.14
```
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
```
[nix-shell:~]$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"18.03pre114739.d0d905668c"
```
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)
```
[nix-shell:~]$ grep build-use-sandbox /etc/nix/nix.conf
grep: /etc/nix/nix.conf: No such file or directory
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29391
