From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grsecurity: Out-of-box experience
Date: Sat, 18 Jun 2016 21:16:49 +0000
Message-ID: <15293.c226965332@nixpkgs.nixlore.dev>
In-Reply-To: <15293@nixpkgs.nixlore.dev>
References: <15293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15293#issuecomment-226965332
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I tried this out, on the latest master code (as of Thursday).
I still cannot get off the grsec kernel without a reboot, or do any other `nixos-rebuild switch` for that matter
```
[Thu 16/06/16 22:20 UTC][pts/0][x86_64/linux-gnu/4.5.7-grsec][5.2]
<root@nixus:~>
zsh 17 # nixos-rebuild switch -I nixpkgs=/home/nequi/dev/nix/nixpkgs
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/0xjpwhs3c3rrl8cn9v3j2qvyajq6sqh2-sbt-0.13.11.drv
  /nix/store/5xgh0xq918gyr2b4jknv9ch4ap5wlayl-kernel-modules-shrunk.drv
  /nix/store/11pbp9yqdf0qz426zknxvbn4cvqxlram-stage-1-init.sh.drv
  /nix/store/i2hg4xjp6dfi58c7m9sgwy5kykihin7g-minecraft-2015.07.24.drv
  /nix/store/ln8b7jdb9v3ha5188cisnwi5vn07iv89-scala-2.11.8.drv
  /nix/store/mz2cvywsq6zl0rlwikafj0gwgzw8s3gs-nixos-version.drv
  /nix/store/95g4ngzhcvmrciv93r69c7d130vk0ny1-system-path.drv
  /nix/store/ayilv2j4an7lzy48mbbmfgkfdc1w2fck-dbus-conf.drv
  /nix/store/7l4fpqlc0pks43q85xy0y66d4dqiv1rm-unit-dbus.service.drv
  /nix/store/g0vbclmjl6drz5vwfl0vph0zvsk61bkl-unit-polkit.service.drv
  /nix/store/yscjvrny6bg0jha48d3hbg33h2635di7-unit-cpufreq.service.drv
  /nix/store/2b9kf6kpdy32j9rmly85ny2hwqaxs52i-system-units.drv
  /nix/store/g58k24wrnn5396sygy6yf2ymwjpd5a6m-issue.drv
  /nix/store/i6p00mav3i492pj2668f778mhkkrp13i-initrd.drv
  /nix/store/m2rvagh3hxxmdwr53m5j623vilfmgf0q-firmware.drv
  /nix/store/n7kn6lwc5h2n2dvw4nswa4k1w2d57ff8-etc-nixos.conf.drv
  /nix/store/pzg2l7w1c2a0aiaf3ajm4vvxxamaprhs-etc-os-release.drv
  /nix/store/klfimmqi7g2fnhqskf8qd6ddjk5mg4h5-etc.drv
  /nix/store/ykfcj1v6szxlvni3q27hcdv6x3xrc64m-nixos-system-nixus-16.09.git.f7ab8f8.drv
these paths will be fetched (74.05 MiB download, 82.32 MiB unpacked):
  /nix/store/gx06q77wmicpiv1y7rvmn79x6c1wn39d-scala-2.11.8.tgz
  /nix/store/ilqv4l931c8p9lbmfysmr5jb4d02572g-linux-4.6.2
  /nix/store/jxf9bwfq84v5lb1iafhcpyacsav85s2s-kernel-modules
fetching path ‘/nix/store/ilqv4l931c8p9lbmfysmr5jb4d02572g-linux-4.6.2’...
building path(s) ‘/nix/store/wy1454pf3mm51zy83x236hdn7724lbmp-etc-os-release’
killing process 1483
error: while setting up the build environment: cannot unmount real root filesystem: Operation not permitted
```
