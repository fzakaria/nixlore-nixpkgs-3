From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pytorch and torchvision conflict when building with cuda support
Date: Wed, 29 May 2019 20:14:48 +0000
Message-ID: <62230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62230
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

@teh @thoughtpolice

Including both `pytorch` and `torchvision` on `<unstable>.python36.withPackages` fails to compile when pytorch is overloaded with cuda support. It looks like there's just a doubly-imported `.convert-caffe2-to-onnx-wrapped` file, although I think the same probably goes for all of the shared transitive dependencies. Here are the logs:
```
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/cjrd7vaq3vq5wa3yshwqkxpl1s28fjs9-python3-3.6.8-env.drv
  /nix/store/cknj80r4cvd38ndf7v6ib3ra3387a8ck-system-path.drv
  /nix/store/vhygvkslg4c6liz1n3kjbsai02r7vgl3-xsession.drv
  /nix/store/llpaf8aknf52lxzg8872b0jdqq88hfgv-desktops.drv
  /nix/store/p5ric6q3aj2vqvb927y80za8k95wc3jp-xsession-wrapper.drv
  /nix/store/3xr2hschpif91jb7v05bv815kb4pdv22-lightdm.conf.drv
  /nix/store/gyr4ip1x2dwsdladmmbw1jjrdapfjsih-unit-accounts-daemon.service.drv
  /nix/store/y1rj4v4pr68fb075k0f27p6zgmi6bvjc-dbus-1.drv
  /nix/store/h0sclbfx3s9k3xrvkgms7v2bk61p8a98-unit-dbus.service.drv
  /nix/store/h4bdb7pv5305k43awrgq0l9hv2x5rr7q-user-units.drv
  /nix/store/m8vh4pfznrw3n7r9lf1iyywmyajzpzyg-unit-dbus.service.drv
  /nix/store/r7icywrm8lfbpdxff50h04971a4y9pr8-unit-polkit.service.drv
  /nix/store/wvmxjkcj72zmimsw55g2hfkkak049wr1-unit-systemd-fsck-.service.drv
  /nix/store/lkv5w7wsh0ji7xdqq1ib5w25kk0k5765-system-units.drv
  /nix/store/nngczgipn903c9zj50rf4y1ry6ka76d0-etc.drv
  /nix/store/pzl9w1qxss6gzylvqram735md6ry21qw-nixos-system-mirzakhani-19.03.172657.cdec6217d98.drv
building '/nix/store/cjrd7vaq3vq5wa3yshwqkxpl1s28fjs9-python3-3.6.8-env.drv'...
collision between `/nix/store/y8d5r83m7gq19d9y8whn0mhs019yih0a-python3.6-pytorch-1.0.0/bin/.convert-caffe2-to-onnx-wrapped' and `/nix/store/pinfh35jcjldm4rmw4f1fb99a77xvqfr-python3.6-pytorch-1.0.0/bin/.convert-caffe2-to-onnx-wrapped'
builder for '/nix/store/cjrd7vaq3vq5wa3yshwqkxpl1s28fjs9-python3-3.6.8-env.drv' failed with exit code 255
cannot build derivation '/nix/store/cknj80r4cvd38ndf7v6ib3ra3387a8ck-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/y1rj4v4pr68fb075k0f27p6zgmi6bvjc-dbus-1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gyr4ip1x2dwsdladmmbw1jjrdapfjsih-unit-accounts-daemon.service.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/r7icywrm8lfbpdxff50h04971a4y9pr8-unit-polkit.service.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wvmxjkcj72zmimsw55g2hfkkak049wr1-unit-systemd-fsck-.service.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vhygvkslg4c6liz1n3kjbsai02r7vgl3-xsession.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/llpaf8aknf52lxzg8872b0jdqq88hfgv-desktops.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/h0sclbfx3s9k3xrvkgms7v2bk61p8a98-unit-dbus.service.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/m8vh4pfznrw3n7r9lf1iyywmyajzpzyg-unit-dbus.service.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/p5ric6q3aj2vqvb927y80za8k95wc3jp-xsession-wrapper.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/3xr2hschpif91jb7v05bv815kb4pdv22-lightdm.conf.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/lkv5w7wsh0ji7xdqq1ib5w25kk0k5765-system-units.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/h4bdb7pv5305k43awrgq0l9hv2x5rr7q-user-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nngczgipn903c9zj50rf4y1ry6ka76d0-etc.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/pzl9w1qxss6gzylvqram735md6ry21qw-nixos-system-mirzakhani-19.03.172657.cdec6217d98.drv': 2 dependencies couldn't be built
error: build of '/nix/store/pzl9w1qxss6gzylvqram735md6ry21qw-nixos-system-mirzakhani-19.03.172657.cdec6217d98.drv' failed
```
### Steps to reproduce

On an unstable branch, or with `unstable = import <unstable> { };` in packageOverrides (I also set `config = config // <allowUnfree>` but this isn't neccesary to reproduce). This must be on unstable to include fix from #58934 -- you must also use python36 since python37 is still broken via #58934.

Add the following to your `/etc/nixos/configuration.nix`:
```nix
environment.systemPackages = with pkgs; [
  (unstable.python36.withPackages (ps: with ps; [
      (pytorch.override {
        cudaSupport = true;
        cudatoolkit = pkgs.cudatoolkit_10;
        cudnn = pkgs.cudnn_cudatoolkit_10;
      })
      torchvision
  ]))
];
```
And run `nixos-rebuild build`. You can also set `cudaSupport = false;` in the pytorch overrides to watch this build successfully.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.44, NixOS, 19.03.172657.cdec6217d98 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(stites): `"home-manager"`
 - channels(root): `"nixos-19.03.172657.cdec6217d98, unstable-19.09pre180301.650a295621b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62230
