From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] iptables: switch from iptables-legacy to iptables-nftables-compat
Date: Sat, 25 Jul 2020 12:45:30 +0000
Message-ID: <81172.c663851605@nixpkgs.nixlore.dev>
In-Reply-To: <81172@nixpkgs.nixlore.dev>
References: <81172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81172#issuecomment-663851605
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed it to:
```
  nixpkgs.overlays = [
    (self: super:
      {
        inherit (pr81172) iptables iptables-legacy iptables-nftables-compat;
      }
      )];
```
And now it seems to start recompiling dependencies:
```
nixos-rebuild switch --upgrade
[...]
FAILED: src/shared/libsystemd-shared-243.so 
/nix/store/gszb91i511i16w8jswq3c2gfpff5y7hm-gcc-wrapper-9.2.0/bin/cc  -o src/shared/libsystemd-shared-243.so 'src/shared/5afaae1@@systemd-shared-243@sha/.._libudev_libudev.c.o' 'src/shared/5afaae1@@systemd-shared-243@sha/.._libudev_libudev-device.c.o' 'src/shared/5afaae1@@systemd-shared-243@sha/.._libudev_libudev-enumerate.c.o' 'src/shared/5afaae1@@systemd-shared-243@sha/.._libudev_libudev-hwdb.c.o' 'src/shared/5afaae1@@systemd-shared-243@sha/.._libudev_libudev-list.c.o' 'src/shared/5afaae1@@systemd-shared-243@sha/.._libudev_libudev-monitor.c.o' 'src/shared/5afaae1@@systemd-shared-243@sha/.._libudev_libudev-queue.c.o' 'src/shared/5afaae1@@systemd-shared-243@sha/.._libudev_libudev-util.c.o' -Wl,--as-needed -Wl,--no-undefined -shared -fPIC -Wl,--start-group -Wl,-soname,libsystemd-shared-243.so -Wl,--whole-archive src/shared/libsystemd-shared-243.a src/basic/libbasic.a src/basic/libbasic-gcrypt.a src/libsystemd/libsystemd_static.a src/journal/libjournal-client.a -Wl,--no-whole-archive -Wl,-z,relro -Wl,-z,now -fstack-protector -Wl,--gc-sections -shared -Wl,--version-script=/build/source/src/shared/libshared.sym -pthread -lrt /nix/store/8cb7qaxqdspy22akksh5g6jgxglx4xxz-libcap-2.27-lib/lib/libcap.so -lacl -lgcrypt /nix/store/b4p99mvn4sasvksfx65s0hkmcnhnjl3j-iptables-1.8.4/lib/libip4tc.so /nix/store/b4p99mvn4sasvksfx65s0hkmcnhnjl3j-iptables-1.8.4/lib/libip6tc.so /nix/store/mgp7p62rmb99ia6c2xqmwlr3lcjx1kad-kmod-26/lib/libkmod.so /nix/store/70aj5h17qazabwvb5380zd1mg97whagz-util-linux-2.33.2/lib/libmount.so /nix/store/xm3cqw8771xb9n4y7swxaj7na568ssnz-libseccomp-2.4.2-lib/lib/libseccomp.so /nix/store/x1w67sncli075yf10fiw4inyd97fncg8-libidn2-2.3.0/lib/libidn2.so /nix/store/hyg06lswb80qi8hbzqi5aia3zvfmwk1h-xz-5.2.4/lib/liblzma.so /nix/store/iks5xbdvk9hpyvijwz9j6qkjb74mx4ka-lz4-1.9.2/lib/liblz4.so /nix/store/70aj5h17qazabwvb5380zd1mg97whagz-util-linux-2.33.2/lib/libblkid.so -lacl -lgcrypt -lm -lgcrypt -Wl,--end-group -Wl,-rpath,/nix/store/8cb7qaxqdspy22akksh5g6jgxglx4xxz-libcap-2.27-lib/lib:/nix/store/mgp7p62rmb99ia6c2xqmwlr3lcjx1kad-kmod-26/lib:/nix/store/70aj5h17qazabwvb5380zd1mg97whagz-util-linux-2.33.2/lib:/nix/store/xm3cqw8771xb9n4y7swxaj7na568ssnz-libseccomp-2.4.2-lib/lib:/nix/store/x1w67sncli075yf10fiw4inyd97fncg8-libidn2-2.3.0/lib:/nix/store/hyg06lswb80qi8hbzqi5aia3zvfmwk1h-xz-5.2.4/lib:/nix/store/iks5xbdvk9hpyvijwz9j6qkjb74mx4ka-lz4-1.9.2/lib -Wl,-rpath-link,/nix/store/8cb7qaxqdspy22akksh5g6jgxglx4xxz-libcap-2.27-lib/lib -Wl,-rpath-link,/nix/store/mgp7p62rmb99ia6c2xqmwlr3lcjx1kad-kmod-26/lib -Wl,-rpath-link,/nix/store/70aj5h17qazabwvb5380zd1mg97whagz-util-linux-2.33.2/lib -Wl,-rpath-link,/nix/store/xm3cqw8771xb9n4y7swxaj7na568ssnz-libseccomp-2.4.2-lib/lib -Wl,-rpath-link,/nix/store/x1w67sncli075yf10fiw4inyd97fncg8-libidn2-2.3.0/lib -Wl,-rpath-link,/nix/store/hyg06lswb80qi8hbzqi5aia3zvfmwk1h-xz-5.2.4/lib -Wl,-rpath-link,/nix/store/iks5xbdvk9hpyvijwz9j6qkjb74mx4ka-lz4-1.9.2/lib
/nix/store/vrl3s2bahcfydps003qmm24fylq706fv-binutils-2.31.1/bin/ld: /nix/store/b4p99mvn4sasvksfx65s0hkmcnhnjl3j-iptables-1.8.4/lib/libip4tc.so: error adding symbols: file in wrong format
```
It fails with this systemd error which seems to be related to the incompatibility mentioned above :( Is it possible to disable iptables-support in Systemd?

Best regards
Jonas
