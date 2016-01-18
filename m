From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Various changes and fixes with the general aim to support netbooting NixOS
Date: Mon, 18 Jan 2016 13:20:56 +0000
Message-ID: <2920.c172525930@nixpkgs.nixlore.dev>
In-Reply-To: <2920@nixpkgs.nixlore.dev>
References: <2920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2920#issuecomment-172525930
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep. Like two years ago.

You'd be surprised, but the biggest problem with my approach is that for
generic usability (installer is trivial) it needs a series of patches to
nixos most of which are either applied very slowly (#10996, e.g. that
one seems to be about GRUB, but I actually invented it to generate
pretty PXELINUX menus), need help to become backward compatible and are
stalled (#11529, this seems to be about simple refactoring, but the
actual point of that is that it allows one to easily duplicate
`options.networking` expressions so that one could define networking for
a whole cluster in a single pretty config), pretty much rejected
(#11484, I can't boot anything useful (except the installer and trivial
configs) without that) or actually rejected (#6969, I use
`nixpkgs.config` a lot, overrides are overrated). Considering the facts
that my branch has ~80 patches more (1/2 of those are actually pretty
useful to massive farming via PXE) and flaming in issues about my
changes actually takes more time that implementing those changes, you'd
understand why I'm not thrilled about pushing them. Hopefully, most of
the stuff I need gets merged a little by little or reimplemented by
someone else in a couple years, and then my `services.netboot.menu`
(which immediately needs at least 10, if not more, of those patches to
be barely functional) thing will be usable on vanilla nixos.

(Yep, I actually though about forking nixpkgs on this point, but I hate
merging, and git can't handle upstream rebases, so my hypothetical users
would need to checkout new branches, which isn't nice.)

I understand why @sleinen implemented his thing, installing via PXE is
awesome, but I wanted a generic thing, I implemented it and now I just
rebase it on top of upstream/master once in a while.

Also, my approach is somewhat more verbose than I'd like, e.g.:

```
  networking.firewall = {
    enable = true;
    allowPing = true;
    checkReversePath = false;
    allowedTCPPorts = [ 80 ] ++ [ 53 69 ] ++ [ 111 832 2049 ] ++ [ 389 ];
    allowedUDPPorts =           [ 53 69 ] ++ [ 111 832 2049 ];
    extraCommands = ''
      iptables -A nixos-fw -j nixos-fw-accept -p tcp -m multiport --dports 30000:64000
      iptables -A nixos-fw -j nixos-fw-accept -p udp -m multiport --dports 30000:64000
    '';
  };

  services.dnsmasq = {
    enable = true;
    resolveLocalQueries = true;
    extraConfig = ''
      domain = lan
      dhcp-fqdn
      dhcp-range = 192.168.1.100,192.168.1.254,255.255.255.0,192.168.1.255,6h
      dhcp-boot = lpxelinux.0,alice.lan,192.168.1.2
    '';
  };

  services.nfs.server = {
    enable = true;
    exports = ''
      /nix/store 192.168.1.0/255.255.255.0(ro,all_squash,async)
      /home/tv 192.168.1.0/255.255.255.0(rw,no_root_squash)
    '';
  };

  services.atftpd = {
    enable = true;
    root = "${config.services.netboot.menu.output}";
  };

  services.netboot.menu = {
    prefix = "http://192.168.1.1/boot/";

    default.entries = {
      "atv" = {
        label = "TV";
        key = "t";
        isDefault = true;
        config = {
          require = [ ./tv.nix ];
          services.netboot.client.nfsServer = "192.168.1.1";
        };
      };
      "dumb" = {
        label = "Cluster node";
        key = "h";
        config = {
          nixpkgs.system = "x86_64-linux";
          require = [
            ./node.nix
            ./localization/dvorak.nix
          ];
          services.netboot.client.nfsServer = "192.168.1.1";
        };
      };
    };
  };
```

Most of that crap is just the nature of PXE booting, but e.g. those
repeating

```
services.netboot.client.nfsServer = "192.168.1.1";
```

lines drive my crazy, especially when there's a ton of entries there,
but I can handle it, yes.
