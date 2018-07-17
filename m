From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: while setting up the build environment: getting attributes of path '/etc/hosts': Permission denied
Date: Tue, 17 Jul 2018 19:37:23 +0000
Message-ID: <41651.c405702448@nixpkgs.nixlore.dev>
In-Reply-To: <41651@nixpkgs.nixlore.dev>
References: <41651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41651#issuecomment-405702448
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm I've simplified my configuration to the maximum, and stil get the same error, as long as I include one of the affected packages.
I'm building with ``nixos-rebuild test -I nixos-config=/home/me/test.nix -I nixpkgs=$NIXPKGS``

This nixpkgs has a new version and hash for ``ir.lv2``.
Without that, it doesn't build either, but that's because of library incompatibilities.

The content of ``test.nix`` is:
```
{pkgs, config, ...}: with pkgs;
{
  fileSystems =
  {
    "/" =
    {
      device = "/dev/mapper/VolGroup-nixos";
      fsType = "ext4";
      options = [ "relatime" "errors=remount-ro" "discard" ];
    };
    "/home" =
    { device = "/dev/mapper/VolGroup-home";
      fsType = "ext4";
      options = [ "relatime" "errors=remount-ro" "discard" ];
    };
  };

  swapDevices = [{
    device = "/dev/mapper/VolGroup-swap";
  }];

  boot.loader.systemd-boot.enable = true;

  environment.systemPackages = [    ir.lv2 ];
}
```
The output is:
```
nixos-rebuild test -I nixos-config=/home/bart/test.nix -I nixpkgs=$NIXPKGS                                                                                                               [21:25:54]
warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring
building Nix...
warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring
building the system configuration...
warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring
trace: warning: You don't have `system.nixos.stateVersion` explicitly set. Expect things to break.
these derivations will be built:
  /nix/store/nsalgsff163hzh63nqd6h9q916w06x0g-source.drv
  /nix/store/3n7hzab254q4mq65ly9593mj68v4aqj8-ir.lv2-1.2.4.drv
  /nix/store/ahhcn3scpzwwvs6ddfd64hwxir4ibfa3-system-path.drv
  /nix/store/2pidp87ir57gvhq3hl7qgrswwpa1c6nl-dbus-1.drv
  /nix/store/9fjg194j29lkfnxdwispy3c30ii3jsl3-hwdb.bin.drv
  /nix/store/1klbk9dj3i9s97by9alfxhyg3kf2r950-unit-script.drv
  /nix/store/1r4xjanizabchqzkb8dnb2p9mfj2bdkw-unit-post-resume.service.drv
  /nix/store/5hdw4znjv9nh7pppsrzndl4y04rhk564-unit-polkit.service.drv
  /nix/store/6i1bhbv7n8xy1mb9z5n58ij1868ny37r-unit-systemd-fsck-.service.drv
  /nix/store/lzviz5pkyfb3msnk5f2lncd17c5b3s88-unit-dbus.service.drv
  /nix/store/kfplkadmas91fvdwwiywya786bv3fvmm-unit-script.drv
  /nix/store/qhdghd2689r31jw0zfyss5ylj2vwr4n6-unit-pre-sleep.service.drv
  /nix/store/zdh0cc75n3xrapjjq0iqnqjmhkgajka2-firewall-stop.drv
  /nix/store/1w7j7gh0n9gz68plskjq9sdhml1pj2lq-firewall-reload.drv
  /nix/store/zsy80j1zsf77fz9fmldai4dn00hywida-unit-firewall.service.drv
  /nix/store/lpskpfrrsw2dmjfvzibxh9ilrff00mv0-system-units.drv
  /nix/store/46f6sgdck8j0498qnblyg2h4iiq6pig8-unit-dbus.service.drv
  /nix/store/wmqmzspnp4lhx1b8cmfp5khim56h4dqd-user-units.drv
  /nix/store/3jp4w9dnnir6fpyxl4d2fcay80gd7gsj-etc.drv
  /nix/store/623aa959y1kvnfhbsz69byhps8v8h221-stage-1-init.sh.drv
  /nix/store/530yqs4gmxcmigm2gbby6rsgpzam2bym-initrd.drv
  /nix/store/0byxkzclx6a6h44a9vkwkv4jkc68c1dh-nixos-system-nixos-18.09.git.dae9cf6.drv
building '/nix/store/9fjg194j29lkfnxdwispy3c30ii3jsl3-hwdb.bin.drv'...
building '/nix/store/zdh0cc75n3xrapjjq0iqnqjmhkgajka2-firewall-stop.drv'...
building '/nix/store/1klbk9dj3i9s97by9alfxhyg3kf2r950-unit-script.drv'...
building '/nix/store/kfplkadmas91fvdwwiywya786bv3fvmm-unit-script.drv'...
Adding hwdb files for package /nix/store/mhjpsx24jwm660rkcf43yrm2kww8q8y9-systemd-238
error: while setting up the build environment: getting attributes of path '/etc/hosts': Permission denied
```
I also get the error if I change
```
environment.systemPackages = [    ir.lv2 ];
``` 
into:

```
  environment.systemPackages = [    m32edit ];
  nixpkgs.config.allowUnfree = true;
```
and build without ``-I nixpkgs=$NIXPKGS``.



How can I continue troubleshooting?
