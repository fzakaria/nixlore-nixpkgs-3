From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [nvidia] : 404 error while installing nvidia driver
Date: Fri, 12 May 2017 08:18:54 +0000
Message-ID: <25721.c301014588@nixpkgs.nixlore.dev>
In-Reply-To: <25721@nixpkgs.nixlore.dev>
References: <25721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25721#issuecomment-301014588
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MP2E , @vcunat : How can I use the latest? Building with `--upgrade` doesn't solved the problem.

    [root@earth:~]# nix-channel --list
    nixos https://nixos.org/channels/nixos-unstable

    [root@earth:~]# nixos-rebuild build --upgrade
    downloading Nix expressions from ‘https://d3g5gsiof5omrk.cloudfront.net/nixos/unstable/nixos-17.09pre107265.0afb6d789c/nixexprs.tar.xz’...
    downloading ‘https://d3g5gsiof5omrk.cloudfront.net/nixos/unstable/nixos-17.09pre107265.0afb6d789c/nixexprs.tar.xz’... [7487/9485 KiB, 1475.6 KiB/s]
    unpacking channels...
    building Nix...
    building the system configuration...
    these derivations will be built:
      /nix/store/yvsly9idn2zhs99m4v80rmpknik42gcm-nvidia.drv
      /nix/store/8c19p635f80b5jxvz1nb2xjf7x4s74q8-nvidia-x11-375.39-4.9.27.drv
      /nix/store/ypfkz02258cwa81kg9ldp1d5lm5rrvh0-xserver.conf.drv
      /nix/store/b6nxvh1bvgy9si6v1p1imihzr7m9zjqn-xserver-wrapper.drv
      /nix/store/1msl2r65vkld9dkip0rsfl2ajd0yp41a-sddm.conf.drv
      /nix/store/8wj9hq5r3pdldlk5rkp5j6h1qfl26pwa-nvidia-persistenced-375.39.drv
      /nix/store/pk3yc9grcn2b1yns61q10l58fyk6dwk9-nvidia-settings-375.39.drv
      /nix/store/6jb6vvrwdp667j2k7jri2m2ifccwvwid-system-path.drv
      /nix/store/610irpmgz7xwq7cax713g6yjhm2kxc1p-dbus-1.drv
      /nix/store/1xngplvw8a67bi2z65n4jbpkzc1hndcn-unit-dbus.service.drv
      /nix/store/39b1j35pcbz0yw8b58ngwmb59w1nr7y0-unit-display-manager.service.drv
      /nix/store/fy8yb77kivs0bncfcr72fg87960dxg8c-unit-polkit.service.drv
      /nix/store/z2h41y3ivymppsvpg2z5lqhq2dhxjnj2-unit-systemd-fsck-.service.drv
      /nix/store/hnn1mw8hc98v6gfc3zl4kwwbizb878mj-system-units.drv
      /nix/store/kxk4a45fwd125lzggw2iskzdil6ggm5d-user-units.drv
      /nix/store/5qwl4kn6wdrq3g1bbsbfsjn7p4vs80xh-etc.drv
      /nix/store/ywn9wnfspswkq0ngi48lxm61y2f0fn6a-nvidia-libs.drv
      /nix/store/hnplrz2zhjf9wv1akq52lqildiwzc6fk-opengl-drivers.drv
      /nix/store/kn0vbxm69wxx67k9312gz04i6kj6ac5c-kernel-modules.drv
      /nix/store/mjzpkhqayy3cry4bnjx5kdsm71adhqh8-kernel-modules-shrunk.drv
      /nix/store/ja7k2kwb58dj5idyqvx6aaspq1p5jl08-stage-1-init.sh.drv
      /nix/store/niqf82r1zpds82mdrns2d9pai7clgpd1-initrd.drv
      /nix/store/ji06jn95w7pr5h3f7nprjkwnwgklnqac-nixos-system-earth-17.09pre107265.0afb6d789c.drv
    building path(s) ‘/nix/store/r580h44jw2vlxf8yhbailq59pdqa09rd-nvidia’

    trying https://git.archlinux.org/svntogit/packages.git/plain/trunk/kernel_4.10.patch?h=packages/nvidia
      % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                    Dload  Upload   Total   Spent    Left  Speed
      0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
    curl: (22) The requested URL returned error: 404 
    error: cannot download nvidia from any mirror
    builder for ‘/nix/store/yvsly9idn2zhs99m4v80rmpknik42gcm-nvidia.drv’ failed with exit code 1
    cannot build derivation ‘/nix/store/8c19p635f80b5jxvz1nb2xjf7x4s74q8-nvidia-x11-375.39-4.9.27.drv’: 1 dependencies couldn't be built
    cannot build derivation ‘/nix/store/kn0vbxm69wxx67k9312gz04i6kj6ac5c-kernel-modules.drv’: 1 dependencies couldn't be built
    cannot build derivation ‘/nix/store/ywn9wnfspswkq0ngi48lxm61y2f0fn6a-nvidia-libs.drv’: 1 dependencies couldn't be built
    cannot build derivation ‘/nix/store/8wj9hq5r3pdldlk5rkp5j6h1qfl26pwa-nvidia-persistenced-375.39.drv’: 1 dependencies couldn't be built
    cannot build derivation ‘/nix/store/pk3yc9grcn2b1yns61q10l58fyk6dwk9-nvidia-settings-375.39.drv’: 1 dependencies couldn't be built
    cannot build derivation ‘/nix/store/39b1j35pcbz0yw8b58ngwmb59w1nr7y0-unit-display-manager.service.drv’: 1 dependencies couldn't be built
    cannot build derivation ‘/nix/store/ypfkz02258cwa81kg9ldp1d5lm5rrvh0-xserver.conf.drv’: 1 dependencies couldn't be built
    cannot build derivation ‘/nix/store/mjzpkhqayy3cry4bnjx5kdsm71adhqh8-kernel-modules-shrunk.drv’: 1 dependencies couldn't be built
    cannot build derivation ‘/nix/store/hnplrz2zhjf9wv1akq52lqildiwzc6fk-opengl-drivers.drv’: 1 dependencies couldn't be built
    cannot build derivation ‘/nix/store/6jb6vvrwdp667j2k7jri2m2ifccwvwid-system-path.drv’: 3 dependencies couldn't be built
    cannot build derivation ‘/nix/store/b6nxvh1bvgy9si6v1p1imihzr7m9zjqn-xserver-wrapper.drv’: 2 dependencies couldn't be built
    cannot build derivation ‘/nix/store/610irpmgz7xwq7cax713g6yjhm2kxc1p-dbus-1.drv’: 1 dependencies couldn't be built
    cannot build derivation ‘/nix/store/1msl2r65vkld9dkip0rsfl2ajd0yp41a-sddm.conf.drv’: 1 dependencies couldn't be built
    cannot build derivation ‘/nix/store/ja7k2kwb58dj5idyqvx6aaspq1p5jl08-stage-1-init.sh.drv’: 1 dependencies couldn't be built
    cannot build derivation ‘/nix/store/fy8yb77kivs0bncfcr72fg87960dxg8c-unit-polkit.service.drv’: 1 dependencies couldn't be built
    cannot build derivation ‘/nix/store/z2h41y3ivymppsvpg2z5lqhq2dhxjnj2-unit-systemd-fsck-.service.drv’: 1 dependencies couldn't be built
    cannot build derivation ‘/nix/store/niqf82r1zpds82mdrns2d9pai7clgpd1-initrd.drv’: 1 dependencies couldn't be built
    cannot build derivation ‘/nix/store/1xngplvw8a67bi2z65n4jbpkzc1hndcn-unit-dbus.service.drv’: 1 dependencies couldn't be built
    cannot build derivation ‘/nix/store/hnn1mw8hc98v6gfc3zl4kwwbizb878mj-system-units.drv’: 4 dependencies couldn't be built
    cannot build derivation ‘/nix/store/kxk4a45fwd125lzggw2iskzdil6ggm5d-user-units.drv’: 1 dependencies couldn't be built
    cannot build derivation ‘/nix/store/5qwl4kn6wdrq3g1bbsbfsjn7p4vs80xh-etc.drv’: 5 dependencies couldn't be built
    cannot build derivation ‘/nix/store/ji06jn95w7pr5h3f7nprjkwnwgklnqac-nixos-system-earth-17.09pre107265.0afb6d789c.drv’: 5 dependencies couldn't be built
    error: build of ‘/nix/store/ji06jn95w7pr5h3f7nprjkwnwgklnqac-nixos-system-earth-17.09pre107265.0afb6d789c.drv’ failed
