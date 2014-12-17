From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /run/opengl-driver contains udev
Date: Wed, 17 Dec 2014 15:28:28 +0000
Message-ID: <5371.c67338269@nixpkgs.nixlore.dev>
In-Reply-To: <5371@nixpkgs.nixlore.dev>
References: <5371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5371#issuecomment-67338269
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman "error: query type ‘-R’ conflicts with earlier flag"
Without -R:

```
/nix/store/0lq1lrvnrq93aybfw368xvifnirg2zhf-openvpn-2.3.4
+---/nix/store/i11d0d4015p0vbdnjq7lb509v9pwp049-glibc-2.19
|   +---/nix/store/ghvrcvzzd83j4vvynm7kry4n9s42b986-linux-headers-3.7.1
|   |   +---/nix/store/ghvrcvzzd83j4vvynm7kry4n9s42b986-linux-headers-3.7.1 [...]
|   +---/nix/store/i11d0d4015p0vbdnjq7lb509v9pwp049-glibc-2.19 [...]
+---/nix/store/s4y96bp8xzjmlgwqqkmkgh0q9s7khdqb-bash-4.2-p50
|   +---/nix/store/i11d0d4015p0vbdnjq7lb509v9pwp049-glibc-2.19 [...]
|   +---/nix/store/s4y96bp8xzjmlgwqqkmkgh0q9s7khdqb-bash-4.2-p50 [...]
+---/nix/store/0kv7yvc1j8ia224f2xb2i60v9c9hxflg-openssl-1.0.1i
|   +---/nix/store/i11d0d4015p0vbdnjq7lb509v9pwp049-glibc-2.19 [...]
|   +---/nix/store/jlr4482z8ispdghxiy63rhf63kaphaz4-perl-5.16.3
|   |   +---/nix/store/i11d0d4015p0vbdnjq7lb509v9pwp049-glibc-2.19 [...]
|   |   +---/nix/store/mbq4nwsyjf3wpj00pxls75pikczizs16-coreutils-8.21
|   |   |   +---/nix/store/i11d0d4015p0vbdnjq7lb509v9pwp049-glibc-2.19 [...]
|   |   |   +---/nix/store/g0fzvg4adlwibyxa26jrvzdnpd63grnp-acl-2.2.52
|   |   |   |   +---/nix/store/i11d0d4015p0vbdnjq7lb509v9pwp049-glibc-2.19 [...]
|   |   |   |   +---/nix/store/qf04wrishkjhk27yib92gnlasqg5s38n-attr-2.4.47
|   |   |   |   |   +---/nix/store/i11d0d4015p0vbdnjq7lb509v9pwp049-glibc-2.19 [...]
|   |   |   |   |   +---/nix/store/qf04wrishkjhk27yib92gnlasqg5s38n-attr-2.4.47 [...]
|   |   |   |   +---/nix/store/g0fzvg4adlwibyxa26jrvzdnpd63grnp-acl-2.2.52 [...]
|   |   |   +---/nix/store/mbq4nwsyjf3wpj00pxls75pikczizs16-coreutils-8.21 [...]
|   |   +---/nix/store/jlr4482z8ispdghxiy63rhf63kaphaz4-perl-5.16.3 [...]
|   +---/nix/store/s4y96bp8xzjmlgwqqkmkgh0q9s7khdqb-bash-4.2-p50 [...]
|   +---/nix/store/0kv7yvc1j8ia224f2xb2i60v9c9hxflg-openssl-1.0.1i [...]
+---/nix/store/nxxx1sh0yjx9gkp9ws9inbg07kr17dmg-linux-pam-1.1.8
|   +---/nix/store/i11d0d4015p0vbdnjq7lb509v9pwp049-glibc-2.19 [...]
|   +---/nix/store/s4y96bp8xzjmlgwqqkmkgh0q9s7khdqb-bash-4.2-p50 [...]
|   +---/nix/store/46ymylcf2fjv9lxmizd0n1azis771wyf-cracklib-2.9.1
|   |   +---/nix/store/i11d0d4015p0vbdnjq7lb509v9pwp049-glibc-2.19 [...]
|   |   +---/nix/store/s4y96bp8xzjmlgwqqkmkgh0q9s7khdqb-bash-4.2-p50 [...]
|   |   +---/nix/store/46ymylcf2fjv9lxmizd0n1azis771wyf-cracklib-2.9.1 [...]
|   +---/nix/store/nxxx1sh0yjx9gkp9ws9inbg07kr17dmg-linux-pam-1.1.8 [...]
+---/nix/store/8bczpiv9j5d660s2fk6qc39qjl0h5ffv-systemd-212
|   +---/nix/store/i11d0d4015p0vbdnjq7lb509v9pwp049-glibc-2.19 [...]
|   +---/nix/store/9ikh5ifbi15iq2d9kcgmg28kzzzw2jx1-zlib-1.2.8
|   |   +---/nix/store/i11d0d4015p0vbdnjq7lb509v9pwp049-glibc-2.19 [...]
|   |   +---/nix/store/9ikh5ifbi15iq2d9kcgmg28kzzzw2jx1-zlib-1.2.8 [...]
|   +---/nix/store/s4y96bp8xzjmlgwqqkmkgh0q9s7khdqb-bash-4.2-p50 [...]
|   +---/nix/store/xsaa7rk3x41rqald5yfyaz3jxfkihajg-libffi-3.0.13
|   |   +---/nix/store/i11d0d4015p0vbdnjq7lb509v9pwp049-glibc-2.19 [...]
|   |   +---/nix/store/xsaa7rk3x41rqald5yfyaz3jxfkihajg-libffi-3.0.13 [...]
|   +---/nix/store/09xd19lf1rkvwfpy1z3zd36790k05mh4-glib-2.40.0
|   |   +---/nix/store/i11d0d4015p0vbdnjq7lb509v9pwp049-glibc-2.19 [...]
|   |   +---/nix/store/9ikh5ifbi15iq2d9kcgmg28kzzzw2jx1-zlib-1.2.8 [...]
|   |   +---/nix/store/s4y96bp8xzjmlgwqqkmkgh0q9s7khdqb-bash-4.2-p50 [...]
|   |   +---/nix/store/7hhygy0k5m5lm6licb5apfrryfbjz4xi-python-2.7.8
|   |   |   +---/nix/store/i11d0d4015p0vbdnjq7lb509v9pwp049-glibc-2.19 [...]
|   |   |   +---/nix/store/s4y96bp8xzjmlgwqqkmkgh0q9s7khdqb-bash-4.2-p50 [...]
|   |   |   +---/nix/store/0kv7yvc1j8ia224f2xb2i60v9c9hxflg-openssl-1.0.1i [...]
|   |   |   +---/nix/store/9ikh5ifbi15iq2d9kcgmg28kzzzw2jx1-zlib-1.2.8 [...]
|   |   |   +---/nix/store/mbq4nwsyjf3wpj00pxls75pikczizs16-coreutils-8.21 [...]
|   |   |   +---/nix/store/n2zcibvfxg6k2wpiipd8bzmc46q0vjy6-gcc-4.8.3
|   |   |   |   +---/nix/store/i11d0d4015p0vbdnjq7lb509v9pwp049-glibc-2.19 [...]
|   |   |   |   +---/nix/store/9ikh5ifbi15iq2d9kcgmg28kzzzw2jx1-zlib-1.2.8 [...]
|   |   |   |   +---/nix/store/n2zcibvfxg6k2wpiipd8bzmc46q0vjy6-gcc-4.8.3 [...]
|   |   |   +---/nix/store/qcpcs24jzqa0v7ks06f7289mx3ghsly8-bzip2-1.0.6
|   |   |   |   +---/nix/store/i11d0d4015p0vbdnjq7lb509v9pwp049-glibc-2.19 [...]
|   |   |   |   +---/nix/store/qcpcs24jzqa0v7ks06f7289mx3ghsly8-bzip2-1.0.6 [...]
|   |   |   +---/nix/store/7hhygy0k5m5lm6licb5apfrryfbjz4xi-python-2.7.8 [...]
|   |   +---/nix/store/fzcvy260xic99hrr3xiic5yv60ip4yvl-libelf-0.8.13
|   |   |   +---/nix/store/i11d0d4015p0vbdnjq7lb509v9pwp049-glibc-2.19 [...]
|   |   |   +---/nix/store/fzcvy260xic99hrr3xiic5yv60ip4yvl-libelf-0.8.13 [...]
|   |   +---/nix/store/j0wc70gijkl00cgziqww0sz090a6gkbj-pcre-8.35
|   |   |   +---/nix/store/i11d0d4015p0vbdnjq7lb509v9pwp049-glibc-2.19 [...]
|   |   |   +---/nix/store/n2zcibvfxg6k2wpiipd8bzmc46q0vjy6-gcc-4.8.3 [...]
|   |   |   +---/nix/store/s4y96bp8xzjmlgwqqkmkgh0q9s7khdqb-bash-4.2-p50 [...]
|   |   |   +---/nix/store/j0wc70gijkl00cgziqww0sz090a6gkbj-pcre-8.35 [...]
|   |   +---/nix/store/jlr4482z8ispdghxiy63rhf63kaphaz4-perl-5.16.3 [...]
|   |   +---/nix/store/xsaa7rk3x41rqald5yfyaz3jxfkihajg-libffi-3.0.13 [...]
|   |   +---/nix/store/09xd19lf1rkvwfpy1z3zd36790k05mh4-glib-2.40.0 [...]
|   +---/nix/store/1z9l8rr0ai95fm7mawdp2l9an8k6w3nn-kbd-1.15.3
|   |   +---/nix/store/i11d0d4015p0vbdnjq7lb509v9pwp049-glibc-2.19 [...]
|   |   +---/nix/store/p0z2yw63cqwv0ics21s70ys4lc75swin-gzip-1.6
|   |   |   +---/nix/store/i11d0d4015p0vbdnjq7lb509v9pwp049-glibc-2.19 [...]
|   |   |   +---/nix/store/p0z2yw63cqwv0ics21s70ys4lc75swin-gzip-1.6 [...]
|   |   +---/nix/store/qcpcs24jzqa0v7ks06f7289mx3ghsly8-bzip2-1.0.6 [...]
|   |   +---/nix/store/s4y96bp8xzjmlgwqqkmkgh0q9s7khdqb-bash-4.2-p50 [...]
|   |   +---/nix/store/1z9l8rr0ai95fm7mawdp2l9an8k6w3nn-kbd-1.15.3 [...]
|   +---/nix/store/3fd3pmh7gciw3dh7m4qzg8ymss2xssiq-sysvtools-2.88dsf
|   |   +---/nix/store/i11d0d4015p0vbdnjq7lb509v9pwp049-glibc-2.19 [...]
|   +---/nix/store/62dvqhja7pmh2qbf12yv0262a7hq6z44-libgpg-error-1.16
|   |   +---/nix/store/i11d0d4015p0vbdnjq7lb509v9pwp049-glibc-2.19 [...]
|   |   +---/nix/store/s4y96bp8xzjmlgwqqkmkgh0q9s7khdqb-bash-4.2-p50 [...]
|   |   +---/nix/store/62dvqhja7pmh2qbf12yv0262a7hq6z44-libgpg-error-1.16 [...]
|   +---/nix/store/g0fzvg4adlwibyxa26jrvzdnpd63grnp-acl-2.2.52 [...]
|   +---/nix/store/hin8lv0bmw9g3hl3ma03c30g5rly3kj7-kmod-18
|   |   +---/nix/store/i11d0d4015p0vbdnjq7lb509v9pwp049-glibc-2.19 [...]
|   |   +---/nix/store/hin8lv0bmw9g3hl3ma03c30g5rly3kj7-kmod-18 [...]
|   +---/nix/store/lbhbgw3akp48hc78qy66yyhavxr0vag5-libgcrypt-1.5.4
|   |   +---/nix/store/i11d0d4015p0vbdnjq7lb509v9pwp049-glibc-2.19 [...]
|   |   +---/nix/store/s4y96bp8xzjmlgwqqkmkgh0q9s7khdqb-bash-4.2-p50 [...]
|   |   +---/nix/store/62dvqhja7pmh2qbf12yv0262a7hq6z44-libgpg-error-1.16 [...]
|   |   +---/nix/store/lbhbgw3akp48hc78qy66yyhavxr0vag5-libgcrypt-1.5.4 [...]
|   +---/nix/store/lla8bj7kp6v306hi8rykmgxzrk9ld6cs-xz-5.0.5
|   |   +---/nix/store/i11d0d4015p0vbdnjq7lb509v9pwp049-glibc-2.19 [...]
|   |   +---/nix/store/lla8bj7kp6v306hi8rykmgxzrk9ld6cs-xz-5.0.5 [...]
|   +---/nix/store/mbq4nwsyjf3wpj00pxls75pikczizs16-coreutils-8.21 [...]
|   +---/nix/store/nxxx1sh0yjx9gkp9ws9inbg07kr17dmg-linux-pam-1.1.8 [...]
|   +---/nix/store/s04pyl9g5ppii0yywsivxqva1s6dz48v-libcap-2.22
|   |   +---/nix/store/i11d0d4015p0vbdnjq7lb509v9pwp049-glibc-2.19 [...]
|   |   +---/nix/store/qf04wrishkjhk27yib92gnlasqg5s38n-attr-2.4.47 [...]
|   +---/nix/store/s8qwql5k5k965sd0lwpgk3cfislsf4g4-util-linux-2.25.1
|   |   +---/nix/store/i11d0d4015p0vbdnjq7lb509v9pwp049-glibc-2.19 [...]
|   |   +---/nix/store/9ikh5ifbi15iq2d9kcgmg28kzzzw2jx1-zlib-1.2.8 [...]
|   |   +---/nix/store/s4y96bp8xzjmlgwqqkmkgh0q9s7khdqb-bash-4.2-p50 [...]
|   |   +---/nix/store/nxxx1sh0yjx9gkp9ws9inbg07kr17dmg-linux-pam-1.1.8 [...]
|   |   +---/nix/store/s8qwql5k5k965sd0lwpgk3cfislsf4g4-util-linux-2.25.1 [...]
|   +---/nix/store/ws10fvkjnafbcak8n6k7as3pai4p7qfa-libmicrohttpd-0.9.37
|   |   +---/nix/store/i11d0d4015p0vbdnjq7lb509v9pwp049-glibc-2.19 [...]
|   |   +---/nix/store/ws10fvkjnafbcak8n6k7as3pai4p7qfa-libmicrohttpd-0.9.37 [...]
|   +---/nix/store/8bczpiv9j5d660s2fk6qc39qjl0h5ffv-systemd-212 [...]
+---/nix/store/hvjwz1d0s49v4gvdwzgicd9q0yffx7nf-iproute2-3.16.0
|   +---/nix/store/i11d0d4015p0vbdnjq7lb509v9pwp049-glibc-2.19 [...]
|   +---/nix/store/5gnv2sf5m60kgmszp8cg077grln945ww-iptables-1.4.21
|   |   +---/nix/store/i11d0d4015p0vbdnjq7lb509v9pwp049-glibc-2.19 [...]
|   |   +---/nix/store/5gnv2sf5m60kgmszp8cg077grln945ww-iptables-1.4.21 [...]
|   +---/nix/store/s4y96bp8xzjmlgwqqkmkgh0q9s7khdqb-bash-4.2-p50 [...]
|   +---/nix/store/xyiqiknbw993fqaz3pxj69hxahradsx1-db-5.3.28
|   |   +---/nix/store/i11d0d4015p0vbdnjq7lb509v9pwp049-glibc-2.19 [...]
|   |   +---/nix/store/n2zcibvfxg6k2wpiipd8bzmc46q0vjy6-gcc-4.8.3 [...]
|   |   +---/nix/store/xyiqiknbw993fqaz3pxj69hxahradsx1-db-5.3.28 [...]
|   +---/nix/store/hvjwz1d0s49v4gvdwzgicd9q0yffx7nf-iproute2-3.16.0 [...]
+---/nix/store/x0g6f5nmyw6b5rdwjablh40vhg5vpdg4-lzo-2.08
|   +---/nix/store/i11d0d4015p0vbdnjq7lb509v9pwp049-glibc-2.19 [...]
|   +---/nix/store/x0g6f5nmyw6b5rdwjablh40vhg5vpdg4-lzo-2.08 [...]
+---/nix/store/0lq1lrvnrq93aybfw368xvifnirg2zhf-openvpn-2.3.4 [...]
```

Is it? 
`$ nix-channel --list` = ""
`# nix-channel --list` = "nixos http://nixos.org/channels/nixos-unstable"
