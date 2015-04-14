From: "theionum" <theionum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: oraclejdk8, buildpath for archive not recognized
Date: Tue, 14 Apr 2015 17:59:54 +0000
Message-ID: <7382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7382
X-GitHub-Login: theionum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to use the following package:

```
  environment.systemPackages = with pkgs; [
    oraclejdk8
  ];

```

Using just

```
nixos-rebuild switch
```

will yield the following error:

```
[root@laptop:/]# nixos-rebuild switch
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/62kwfp9gixsqaw66j1vqik4s89qskwkb-jdk-8u40-linux-x64.tar.gz.drv
  /nix/store/hkv5iv2n69b2m15hl1lq4dah6s4bakkb-oraclejdk-8u40.drv
  /nix/store/9cqqh4jfcraj40zs3hyw3gv76j9ffv87-system-path.drv
  /nix/store/9z7m3p71dmri6v8mwz9sdkkha9n3727f-system-crontab.drv
  /nix/store/gj5baymzqa8fs0c0gfai2l3w28x6aqyf-unit-script.drv
  /nix/store/7265v58pr44267glvy1kx7qjixkgk8gl-unit-cron.service.drv
  /nix/store/mkdvnw3z907zi2s250xxqbwv5qq56dyp-dbus-conf.drv
  /nix/store/il8kdnmjv17z44chkpn9fn4lb1jfbd7g-unit-polkit.service.drv
  /nix/store/yh14iccy5nfq06i5dqgyyd06i73a4rq9-system-units.drv
  /nix/store/95md0321g5dmn44hh9zki4j5xvakiv3m-etc.drv
  /nix/store/hc6ni58zss9hbnms65l3d7sd8qzfizif-nixos-15.05pre60707.4e51a46.drv
these paths will be fetched (10.57 MiB download, 34.75 MiB unpacked):
  /nix/store/49d293g968wcqnx7vfr2hhsw85lbklgz-libwebp-0.4.3
  /nix/store/5kvxbzv69x8zfyyr6rpv67cm7hh9vnwn-x265-1.5
  /nix/store/b745r22kafq8336h93v9abi93fqm02xh-libav-0.8.17
  /nix/store/w0mcblf6aywbyx7rxzqz0wd610lnfdmb-ffmpeg-2.5.4
fetching path ‘/nix/store/b745r22kafq8336h93v9abi93fqm02xh-libav-0.8.17’...
fetching path ‘/nix/store/49d293g968wcqnx7vfr2hhsw85lbklgz-libwebp-0.4.3’...
fetching path ‘/nix/store/5kvxbzv69x8zfyyr6rpv67cm7hh9vnwn-x265-1.5’...
building path(s) ‘/nix/store/sif69y5fk3ach38f3yi8yqyn15vw69id-jdk-8u40-linux-x64.tar.gz’

***
Unfortunately, we may not download file jdk-8u40-linux-x64.tar.gz automatically.
Please, go to http://www.oracle.com/technetwork/java/javase/downloads/jdk8-downloads-2133151.html, download it yourself, and add it to the Nix store
using either
  nix-store --add-fixed sha256 jdk-8u40-linux-x64.tar.gz
or
  nix-prefetch-url file://path/to/jdk-8u40-linux-x64.tar.gz

***

builder for ‘/nix/store/62kwfp9gixsqaw66j1vqik4s89qskwkb-jdk-8u40-linux-x64.tar.gz.drv’ failed to produce output path ‘/nix/store/sif69y5fk3ach38f3yi8yqyn15vw69id-jdk-8u40-linux-x64.tar.gz’
killing process 2547
killing process 2549
killing process 2548
cannot build derivation ‘/nix/store/hkv5iv2n69b2m15hl1lq4dah6s4bakkb-oraclejdk-8u40.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/9cqqh4jfcraj40zs3hyw3gv76j9ffv87-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/hc6ni58zss9hbnms65l3d7sd8qzfizif-nixos-15.05pre60707.4e51a46.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/hc6ni58zss9hbnms65l3d7sd8qzfizif-nixos-15.05pre60707.4e51a46.drv’ failed
```

So I went on the oracle site to download it. The sha256 fits:

```
[root@laptop:/etc/nixos/store]# sha256sum jdk-8u40-linux-x64.tar.gz
da1ad819ce7b7ec528264f831d88afaa5db34b7955e45422a7e380b1ead6b04d  jdk-8u40-linux-x64.tar.gz
```

I used both methodes described:

```
[root@laptop:/etc/nixos/store]# nix-store --add-fixed sha256 jdk-8u40-linux-x64.tar.gz 
/nix/store/2q6cljnj4xhgshjihas8p9r1ksndvnmg-jdk-8u40-linux-x64.tar.gz

nix-prefetch-url file:///etc/nixos/store/jdk-8u40-linux-x64.tar.gz 
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  165M  100  165M    0     0  2806M      0 --:--:-- --:--:-- --:--:-- 2806M
path is ‘/nix/store/2q6cljnj4xhgshjihas8p9r1ksndvnmg-jdk-8u40-linux-x64.tar.gz’
0kdhsvmb3073lwi59r2mg55v6pdamy41v0sg4qlcazkvrqcxh6ns

```

But when I try to rebuild it fails. Downloading it via wget throws the same error.

```
[root@laptop:/etc/nixos/store]#  wget --no-check-certificate --no-cookies --header "Cookie: oraclelicense=accept-securebackup-cookie" http://download.oracle.com/otn-pub/java/jdk/8u40-b26/jdk-8u40-linux-x64.tar.gz
```

I noticed that the path nix is looking for does not exist:

```
building path(s) ‘/nix/store/sif69y5fk3ach38f3yi8yqyn15vw69id-jdk-8u40-linux-x64.tar.gz’
```

should be:

```
/nix/store/2q6cljnj4xhgshjihas8p9r1ksndvnmg-jdk-8u40-linux-x64.tar.gz
```

So it is looking for wrong build paths, what can I do?

More information:

I am using the unstable channel and have a Lenovo y510p.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7382
