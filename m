From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vlc install builds strange dependencies
Date: Sun, 11 Nov 2018 23:25:46 +0000
Message-ID: <50253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50253
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Is something like `linux-4.18.14` and `etc-fstab.drv` really needed for VLC?
```
[davidak@X230:~]$ nix-env -i vlc
copying path '/nix/store/fha2hwqmjdn7mkq69bshkvh9gv8zv2in-firmware' from 'https://cache.nixos.org'...
copying path '/nix/store/s75i9dc4nrxhkhcqwa3bx43qgbyr4wd3-linux-4.18.14' from 'https://cache.nixos.org'...
copying path '/nix/store/n1zry1vqpkrdvl82vjqp2sj0c7hzdhms-nix.conf' from 'https://cache.nixos.org'...
building '/nix/store/ndf7rw9fhzky7msvysxmnmmmrpmsk2x2-users-groups.json.drv'...
copying path '/nix/store/450cjffhdla4inc7dxbb3g0fcdzkpxz9-dhcpcd-7.0.8' from 'https://cache.nixos.org'...
copying path '/nix/store/ndjp4szbpb4906vqrj1sp5gsbsm8klvd-docbook5-5.0' from 'https://cache.nixos.org'...
copying path '/nix/store/h8rchgiddw3pqrglxzp867niqgadjjir-documentation-highlighter' from 'https://cache.nixos.org'...
copying path '/nix/store/5a2hirxyamk4gknswg89y90bdh45ahlw-fc-cache' from 'https://cache.nixos.org'...
copying path '/nix/store/qm8sjff57l2by4ysl9jgjs27ic16wifa-fc-cache' from 'https://cache.nixos.org'...
copying path '/nix/store/cwq44qzfvx9i0xqvgjmxq0l44kid3x1z-fonts.conf' from 'https://cache.nixos.org'...
copying path '/nix/store/ra4qmby6bydp7ip1h8hjzd0nzb6rq5bh-fc-00-nixos-cache.conf' from 'https://cache.nixos.org'...
copying path '/nix/store/0jdglz49a33i2cnmkgpc9izxi90wchzj-fc-00-nixos-cache.conf' from 'https://cache.nixos.org'...
copying path '/nix/store/3yxairhs4hm4j0rvx2mlnl2dcxlq9wih-keymap' from 'https://cache.nixos.org'...
copying path '/nix/store/19mh3042gp9ngwan3y8g7m1bskqzs3vs-systemd-boot-builder.py' from 'https://cache.nixos.org'...
copying path '/nix/store/hgf7x6ylajiz5pv19sa16qarmalqz9b3-font-penultimate-conf' from 'https://cache.nixos.org'...
copying path '/nix/store/rd6gmdivz7isg2wbh39lk58gdrvc5ibz-tlp-1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/k7pzp4kgmy3f2i8jqyldcigglxgzjps6-fontconfig-etc' from 'https://cache.nixos.org'...
building '/nix/store/df9pdjqcjg3hyjngffy8na4bmij8d8bv-client.conf.drv'...
building '/nix/store/rf65zmiz7ifyw5vizjps3fh7d7f6ryjn-dhcpcd.conf.drv'...
building '/nix/store/2zrfa83zsxpr40p55jzp08h3gs397jy9-dhcpcd.exit-hook.drv'...
building '/nix/store/bwvr1fd9w8dd4m07psxnahai6kv0grfd-etc-10-nixos.rules.drv'...
building '/nix/store/9jkn51r8ahwn1yrvwj7qjjqf955x1g3n-etc-fstab.drv'...
building '/nix/store/cgm3r1r7sr299ay0vbnsjzmg470x746v-etc-hostname.drv'...
building '/nix/store/44k8341f9jd3xhp8wzmrwg6khfzyznx3-etc-nixos.conf.drv'...
building '/nix/store/j0467birvyfrswkf4b2ywsfif167ygw5-etc-nixos.conf.drv'...
building '/nix/store/n98282igznkwjrg96yl39gv9az9n9303-etc-nsswitch.conf.drv'...
building '/nix/store/vfzmfrcz91jrm0dffhp6fw3k6ksq1mlk-etc-ssh_config.drv'...
building '/nix/store/cgyqfykdpxdz32yh05qlk392jrg7v8vb-etc-timesyncd.conf.drv'...
building '/nix/store/sgwykdwxa0ylrrc7vqr2pn44v073q0m2-extra-udev-rules.drv'...
building '/nix/store/wxdsgfd3arxz5p7bsq5pmb3vybn2jhg1-extra-utils.drv'...
building '/nix/store/2xn6yvqc83z6hl9h12k1vwp1dqb50ymi-firewall-start.drv'...
building '/nix/store/g10nh7qylkz7pxfs2nn7s5xrc0yzqfnn-firewall-stop.drv'...
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/[' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/['
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/[[' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/[['
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/acpid' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/acpid'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/add-shell' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/add-shell'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/addgroup' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/addgroup'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/adduser' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/adduser'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/adjtimex' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/adjtimex'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/arch' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/arch'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/arp' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/arp'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/arping' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/arping'
building '/nix/store/a900yz5s8dxngqbvkpph5cz9sr4anz2w-hwdb.bin.drv'...
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/ash' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ash'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/awk' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/awk'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/base64' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/base64'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/basename' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/basename'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/beep' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/beep'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/blkdiscard' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/blkdiscard'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/blkid' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/blkid'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/blockdev' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/blockdev'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/bootchartd' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/bootchartd'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/brctl' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/brctl'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/bunzip2' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/bunzip2'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/busybox' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/busybox'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/bzcat' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/bzcat'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/bzip2' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/bzip2'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/cal' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/cal'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/cat' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/cat'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/chat' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/chat'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/chattr' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/chattr'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/chgrp' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/chgrp'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/chmod' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/chmod'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/chown' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/chown'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/chpasswd' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/chpasswd'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/chpst' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/chpst'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/chroot' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/chroot'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/chrt' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/chrt'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/chvt' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/chvt'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/cksum' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/cksum'
building '/nix/store/bqzfsks4pc18rrbm5yzwrcbkkk3qxrdk-initrd-fsinfo.drv'...
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/clear' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/clear'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/cmp' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/cmp'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/comm' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/comm'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/conspy' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/conspy'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/cp' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/cp'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/cpio' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/cpio'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/crond' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/crond'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/crontab' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/crontab'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/cryptpw' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/cryptpw'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/cttyhack' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/cttyhack'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/cut' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/cut'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/date' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/date'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/dc' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/dc'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/dd' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/dd'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/deallocvt' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/deallocvt'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/delgroup' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/delgroup'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/deluser' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/deluser'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/depmod' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/depmod'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/devmem' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/devmem'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/df' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/df'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/dhcprelay' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/dhcprelay'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/diff' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/diff'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/dirname' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/dirname'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/dmesg' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/dmesg'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/dnsd' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/dnsd'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/dnsdomainname' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/dnsdomainname'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/dos2unix' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/dos2unix'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/dpkg' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/dpkg'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/dpkg-deb' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/dpkg-deb'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/du' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/du'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/dumpkmap' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/dumpkmap'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/dumpleases' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/dumpleases'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/echo' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/echo'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/ed' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ed'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/egrep' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/egrep'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/eject' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/eject'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/env' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/env'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/envdir' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/envdir'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/envuidgid' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/envuidgid'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/ether-wake' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ether-wake'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/expand' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/expand'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/expr' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/expr'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/factor' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/factor'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/fakeidentd' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/fakeidentd'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/fallocate' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/fallocate'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/false' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/false'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/fatattr' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/fatattr'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/fbset' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/fbset'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/fbsplash' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/fbsplash'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/fdflush' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/fdflush'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/fdformat' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/fdformat'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/fdisk' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/fdisk'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/fgconsole' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/fgconsole'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/fgrep' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/fgrep'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/find' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/find'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/findfs' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/findfs'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/flock' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/flock'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/fold' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/fold'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/free' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/free'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/freeramdisk' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/freeramdisk'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/fsck' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/fsck'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/fsck.minix' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/fsck.minix'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/fsfreeze' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/fsfreeze'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/fstrim' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/fstrim'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/fsync' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/fsync'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/ftpd' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ftpd'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/ftpget' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ftpget'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/ftpput' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ftpput'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/fuser' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/fuser'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/getopt' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/getopt'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/getty' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/getty'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/grep' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/grep'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/groups' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/groups'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/gunzip' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/gunzip'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/gzip' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/gzip'
Adding hwdb files for package /nix/store/h3pzqhlqsfh3vads4f0m8abp6pjr45jx-systemd-239
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/halt' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/halt'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/hd' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/hd'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/hdparm' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/hdparm'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/head' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/head'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/hexdump' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/hexdump'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/hexedit' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/hexedit'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/hostid' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/hostid'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/hostname' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/hostname'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/httpd' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/httpd'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/hush' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/hush'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/hwclock' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/hwclock'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/i2cdetect' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/i2cdetect'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/i2cdump' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/i2cdump'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/i2cget' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/i2cget'
building '/nix/store/4ylmsqqiq95v96xns068c3icyb986bwz-firewall-reload.drv'...
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/i2cset' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/i2cset'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/id' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/id'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/ifconfig' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ifconfig'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/ifdown' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ifdown'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/ifenslave' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ifenslave'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/ifplugd' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ifplugd'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/ifup' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ifup'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/inetd' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/inetd'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/init' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/init'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/insmod' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/insmod'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/install' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/install'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/ionice' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ionice'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/iostat' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/iostat'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/ip' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ip'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/ipaddr' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ipaddr'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/ipcalc' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ipcalc'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/ipcrm' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ipcrm'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/ipcs' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ipcs'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/iplink' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/iplink'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/ipneigh' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ipneigh'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/iproute' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/iproute'
Adding hwdb files for package /nix/store/9yiwy4nm0rr0vkzrvvv543dvjv8w5zah-mdadm-4.0
Adding hwdb files for package /nix/store/6zvv2ylyvkvqrvy5qvc7v5xwh2yf05ms-lvm2-2.02.177
Adding hwdb files for package /nix/store/pn9zmj5nx4gn183liwm1kg2spqhjyq9b-bcache-tools-1.0.7
Adding hwdb files for package /nix/store/2r2n848vyfz9dcsnljll1i1gwd2bdipl-libinput-1.11.3
Adding hwdb files for package /nix/store/0qk8p2wdxvkfrx4hxp5m112zj2m7vrp9-udisks-2.8.0
Adding hwdb files for package /nix/store/ph2kn5wb5df45bnqg2shg9lf52aciagf-extra-udev-rules
Adding hwdb files for package /nix/store/99fw60mm1y5r81d1nvy671sqacwgidcs-extra-hwdb-file
Adding hwdb files for package /nix/store/rd6gmdivz7isg2wbh39lk58gdrvc5ibz-tlp-1.1
Generating hwdb database...
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/iprule' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/iprule'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/iptunnel' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/iptunnel'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/kbd_mode' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/kbd_mode'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/kill' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/kill'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/killall' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/killall'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/killall5' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/killall5'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/klogd' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/klogd'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/last' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/last'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/less' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/less'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/link' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/link'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/linux32' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/linux32'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/linux64' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/linux64'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/ln' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ln'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/loadfont' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/loadfont'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/loadkmap' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/loadkmap'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/logger' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/logger'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/login' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/login'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/logname' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/logname'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/logread' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/logread'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/losetup' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/losetup'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/lpd' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/lpd'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/lpq' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/lpq'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/lpr' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/lpr'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/ls' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ls'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/lsattr' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/lsattr'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/lsmod' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/lsmod'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/lsof' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/lsof'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/lspci' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/lspci'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/lsscsi' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/lsscsi'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/lsusb' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/lsusb'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/lzcat' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/lzcat'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/lzma' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/lzma'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/lzop' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/lzop'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/makedevs' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/makedevs'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/makemime' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/makemime'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/man' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/man'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/md5sum' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/md5sum'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/mdev' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/mdev'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/mesg' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/mesg'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/microcom' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/microcom'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/mkdir' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/mkdir'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/mkdosfs' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/mkdosfs'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/mke2fs' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/mke2fs'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/mkfifo' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/mkfifo'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/mkfs.ext2' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/mkfs.ext2'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/mkfs.minix' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/mkfs.minix'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/mkfs.vfat' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/mkfs.vfat'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/mknod' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/mknod'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/mkpasswd' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/mkpasswd'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/mkswap' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/mkswap'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/mktemp' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/mktemp'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/modinfo' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/modinfo'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/modprobe' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/modprobe'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/more' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/more'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/mount' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/mount'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/mountpoint' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/mountpoint'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/mpstat' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/mpstat'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/mt' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/mt'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/mv' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/mv'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/nameif' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/nameif'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/nanddump' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/nanddump'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/nandwrite' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/nandwrite'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/nbd-client' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/nbd-client'

'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/nc' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/nc'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/netstat' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/netstat'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/nice' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/nice'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/nl' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/nl'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/nmeter' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/nmeter'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/nohup' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/nohup'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/nproc' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/nproc'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/nsenter' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/nsenter'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/nslookup' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/nslookup'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/ntpd' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ntpd'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/nuke' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/nuke'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/od' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/od'
building '/nix/store/vn5kyp6xkj27z6s6hx50bh61aykcs8yh-nixos.conf.drv'...
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/openvt' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/openvt'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/partprobe' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/partprobe'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/passwd' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/passwd'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/paste' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/paste'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/patch' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/patch'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/pgrep' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/pgrep'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/pidof' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/pidof'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/ping' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ping'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/ping6' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ping6'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/pipe_progress' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/pipe_progress'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/pivot_root' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/pivot_root'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/pkill' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/pkill'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/pmap' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/pmap'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/popmaildir' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/popmaildir'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/poweroff' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/poweroff'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/powertop' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/powertop'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/printenv' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/printenv'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/printf' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/printf'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/ps' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ps'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/pscan' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/pscan'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/pstree' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/pstree'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/pwd' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/pwd'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/pwdx' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/pwdx'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/raidautorun' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/raidautorun'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/rdate' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/rdate'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/rdev' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/rdev'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/readahead' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/readahead'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/readlink' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/readlink'
building '/nix/store/ax4mjnqswgj7v3p8paj3d8pq3yq2nni4-options-db.xml.drv'...
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/readprofile' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/readprofile'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/realpath' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/realpath'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/reboot' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/reboot'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/reformime' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/reformime'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/remove-shell' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/remove-shell'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/renice' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/renice'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/reset' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/reset'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/resize' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/resize'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/resume' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/resume'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/rev' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/rev'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/rm' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/rm'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/rmdir' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/rmdir'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/rmmod' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/rmmod'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/route' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/route'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/rpm' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/rpm'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/rpm2cpio' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/rpm2cpio'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/rtcwake' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/rtcwake'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/run-init' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/run-init'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/run-parts' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/run-parts'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/runlevel' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/runlevel'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/runsv' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/runsv'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/runsvdir' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/runsvdir'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/rx' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/rx'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/script' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/script'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/scriptreplay' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/scriptreplay'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/sed' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/sed'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/sendmail' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/sendmail'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/seq' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/seq'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/setarch' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/setarch'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/setconsole' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/setconsole'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/setfattr' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/setfattr'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/setfont' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/setfont'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/setkeycodes' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/setkeycodes'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/setlogcons' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/setlogcons'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/setpriv' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/setpriv'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/setserial' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/setserial'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/setsid' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/setsid'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/setuidgid' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/setuidgid'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/sh' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/sh'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/sha1sum' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/sha1sum'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/sha256sum' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/sha256sum'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/sha3sum' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/sha3sum'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/sha512sum' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/sha512sum'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/showkey' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/showkey'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/shred' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/shred'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/shuf' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/shuf'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/slattach' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/slattach'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/sleep' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/sleep'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/smemcap' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/smemcap'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/softlimit' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/softlimit'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/sort' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/sort'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/split' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/split'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/ssl_client' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ssl_client'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/start-stop-daemon' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/start-stop-daemon'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/stat' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/stat'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/strings' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/strings'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/stty' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/stty'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/su' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/su'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/sulogin' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/sulogin'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/sum' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/sum'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/sv' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/sv'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/svc' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/svc'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/svlogd' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/svlogd'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/svok' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/svok'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/swapoff' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/swapoff'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/swapon' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/swapon'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/switch_root' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/switch_root'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/sync' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/sync'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/sysctl' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/sysctl'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/syslogd' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/syslogd'
building '/nix/store/6k547zph2vi1mnc93bvyp6lf5lpw3rcv-pam-environment.drv'...
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/tac' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/tac'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/tail' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/tail'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/tar' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/tar'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/taskset' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/taskset'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/tc' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/tc'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/tcpsvd' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/tcpsvd'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/tee' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/tee'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/telnet' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/telnet'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/telnetd' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/telnetd'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/test' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/test'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/tftp' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/tftp'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/tftpd' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/tftpd'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/time' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/time'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/timeout' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/timeout'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/top' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/top'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/touch' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/touch'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/tr' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/tr'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/traceroute' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/traceroute'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/traceroute6' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/traceroute6'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/true' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/true'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/truncate' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/truncate'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/tty' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/tty'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/ttysize' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ttysize'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/tunctl' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/tunctl'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/ubiattach' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ubiattach'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/ubidetach' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ubidetach'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/ubimkvol' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ubimkvol'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/ubirename' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ubirename'
building '/nix/store/v5y0czdq8qim8ijlqy7qsckpbkvv14b1-set-environment.drv'...
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/ubirmvol' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ubirmvol'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/ubirsvol' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ubirsvol'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/ubiupdatevol' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ubiupdatevol'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/udhcpc' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/udhcpc'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/udhcpd' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/udhcpd'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/udpsvd' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/udpsvd'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/uevent' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/uevent'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/umount' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/umount'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/uname' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/uname'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/unexpand' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/unexpand'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/uniq' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/uniq'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/unix2dos' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/unix2dos'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/unlink' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/unlink'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/unlzma' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/unlzma'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/unshare' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/unshare'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/unxz' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/unxz'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/unzip' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/unzip'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/uptime' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/uptime'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/users' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/users'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/usleep' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/usleep'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/uudecode' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/uudecode'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/uuencode' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/uuencode'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/vconfig' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/vconfig'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/vi' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/vi'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/vlock' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/vlock'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/volname' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/volname'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/w' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/w'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/wall' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/wall'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/watch' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/watch'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/watchdog' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/watchdog'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/wc' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/wc'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/wget' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/wget'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/which' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/which'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/who' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/who'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/whoami' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/whoami'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/whois' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/whois'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/xargs' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/xargs'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/xxd' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/xxd'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/xz' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/xz'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/xzcat' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/xzcat'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/yes' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/yes'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/zcat' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/zcat'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/sbin/zcip' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/zcip'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/[' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/['
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/[[' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/[['
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/acpid' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/acpid'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/add-shell' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/add-shell'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/addgroup' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/addgroup'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/adduser' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/adduser'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/adjtimex' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/adjtimex'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/arch' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/arch'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/arp' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/arp'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/arping' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/arping'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/ash' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ash'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/awk' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/awk'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/base64' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/base64'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/basename' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/basename'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/beep' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/beep'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/blkdiscard' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/blkdiscard'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/blkid' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/blkid'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/blockdev' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/blockdev'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/bootchartd' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/bootchartd'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/brctl' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/brctl'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/bunzip2' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/bunzip2'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/busybox' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/busybox'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/bzcat' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/bzcat'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/bzip2' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/bzip2'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/cal' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/cal'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/cat' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/cat'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/chat' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/chat'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/chattr' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/chattr'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/chgrp' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/chgrp'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/chmod' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/chmod'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/chown' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/chown'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/chpasswd' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/chpasswd'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/chpst' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/chpst'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/chroot' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/chroot'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/chrt' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/chrt'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/chvt' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/chvt'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/cksum' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/cksum'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/clear' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/clear'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/cmp' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/cmp'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/comm' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/comm'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/conspy' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/conspy'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/cp' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/cp'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/cpio' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/cpio'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/crond' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/crond'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/crontab' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/crontab'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/cryptpw' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/cryptpw'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/cttyhack' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/cttyhack'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/cut' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/cut'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/date' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/date'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/dc' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/dc'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/dd' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/dd'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/deallocvt' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/deallocvt'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/delgroup' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/delgroup'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/deluser' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/deluser'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/depmod' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/depmod'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/devmem' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/devmem'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/df' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/df'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/dhcprelay' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/dhcprelay'
building '/nix/store/h56fsc8lrfhar4fhlnwcz431ll44z6n5-chfn.pam.drv'...
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/diff' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/diff'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/dirname' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/dirname'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/dmesg' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/dmesg'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/dnsd' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/dnsd'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/dnsdomainname' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/dnsdomainname'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/dos2unix' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/dos2unix'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/dpkg' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/dpkg'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/dpkg-deb' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/dpkg-deb'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/du' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/du'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/dumpkmap' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/dumpkmap'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/dumpleases' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/dumpleases'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/echo' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/echo'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/ed' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ed'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/egrep' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/egrep'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/eject' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/eject'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/env' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/env'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/envdir' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/envdir'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/envuidgid' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/envuidgid'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/ether-wake' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ether-wake'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/expand' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/expand'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/expr' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/expr'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/factor' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/factor'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/fakeidentd' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/fakeidentd'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/fallocate' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/fallocate'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/false' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/false'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/fatattr' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/fatattr'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/fbset' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/fbset'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/fbsplash' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/fbsplash'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/fdflush' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/fdflush'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/fdformat' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/fdformat'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/fdisk' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/fdisk'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/fgconsole' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/fgconsole'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/fgrep' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/fgrep'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/find' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/find'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/findfs' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/findfs'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/flock' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/flock'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/fold' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/fold'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/free' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/free'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/freeramdisk' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/freeramdisk'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/fsck' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/fsck'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/fsck.minix' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/fsck.minix'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/fsfreeze' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/fsfreeze'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/fstrim' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/fstrim'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/fsync' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/fsync'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/ftpd' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ftpd'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/ftpget' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ftpget'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/ftpput' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ftpput'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/fuser' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/fuser'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/getopt' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/getopt'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/getty' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/getty'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/grep' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/grep'
building '/nix/store/fjvxrsjr3kqpfsyfi2dca87gfxl25cn1-chpasswd.pam.drv'...
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/groups' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/groups'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/gunzip' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/gunzip'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/gzip' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/gzip'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/halt' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/halt'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/hd' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/hd'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/hdparm' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/hdparm'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/head' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/head'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/hexdump' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/hexdump'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/hexedit' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/hexedit'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/hostid' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/hostid'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/hostname' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/hostname'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/httpd' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/httpd'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/hush' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/hush'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/hwclock' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/hwclock'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/i2cdetect' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/i2cdetect'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/i2cdump' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/i2cdump'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/i2cget' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/i2cget'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/i2cset' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/i2cset'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/id' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/id'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/ifconfig' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ifconfig'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/ifdown' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ifdown'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/ifenslave' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ifenslave'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/ifplugd' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ifplugd'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/ifup' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ifup'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/inetd' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/inetd'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/init' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/init'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/insmod' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/insmod'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/install' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/install'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/ionice' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ionice'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/iostat' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/iostat'
building '/nix/store/kz11dr3b4qajmvvfc2a3y82zb5mbs8wn-chsh.pam.drv'...
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/ip' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ip'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/ipaddr' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ipaddr'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/ipcalc' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ipcalc'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/ipcrm' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ipcrm'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/ipcs' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ipcs'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/iplink' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/iplink'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/ipneigh' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ipneigh'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/iproute' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/iproute'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/iprule' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/iprule'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/iptunnel' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/iptunnel'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/kbd_mode' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/kbd_mode'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/kill' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/kill'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/killall' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/killall'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/killall5' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/killall5'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/klogd' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/klogd'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/last' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/last'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/less' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/less'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/link' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/link'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/linux32' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/linux32'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/linux64' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/linux64'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/ln' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ln'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/loadfont' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/loadfont'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/loadkmap' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/loadkmap'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/logger' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/logger'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/login' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/login'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/logname' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/logname'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/logread' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/logread'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/losetup' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/losetup'
building '/nix/store/9r684hd4zv2xp3m3ybp7aqs9z8i2ygq8-cups.pam.drv'...
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/lpd' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/lpd'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/lpq' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/lpq'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/lpr' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/lpr'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/ls' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ls'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/lsattr' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/lsattr'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/lsmod' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/lsmod'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/lsof' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/lsof'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/lspci' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/lspci'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/lsscsi' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/lsscsi'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/lsusb' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/lsusb'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/lzcat' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/lzcat'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/lzma' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/lzma'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/lzop' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/lzop'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/makedevs' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/makedevs'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/makemime' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/makemime'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/man' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/man'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/md5sum' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/md5sum'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/mdev' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/mdev'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/mesg' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/mesg'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/microcom' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/microcom'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/mkdir' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/mkdir'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/mkdosfs' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/mkdosfs'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/mke2fs' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/mke2fs'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/mkfifo' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/mkfifo'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/mkfs.ext2' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/mkfs.ext2'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/mkfs.minix' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/mkfs.minix'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/mkfs.vfat' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/mkfs.vfat'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/mknod' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/mknod'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/mkpasswd' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/mkpasswd'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/mkswap' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/mkswap'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/mktemp' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/mktemp'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/modinfo' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/modinfo'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/modprobe' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/modprobe'
building '/nix/store/3wgi3nafygsc2hrpxirb6dj9pbqvgzp2-etc-profile.drv'...
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/more' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/more'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/mount' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/mount'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/mountpoint' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/mountpoint'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/mpstat' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/mpstat'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/mt' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/mt'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/mv' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/mv'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/nameif' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/nameif'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/nanddump' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/nanddump'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/nandwrite' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/nandwrite'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/nbd-client' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/nbd-client'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/nc' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/nc'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/netstat' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/netstat'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/nice' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/nice'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/nl' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/nl'
building '/nix/store/ms736lazsf2xw661y96bcyya3bk00glx-ftp.pam.drv'...
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/nmeter' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/nmeter'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/nohup' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/nohup'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/nproc' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/nproc'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/nsenter' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/nsenter'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/nslookup' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/nslookup'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/ntpd' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ntpd'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/nuke' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/nuke'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/od' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/od'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/openvt' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/openvt'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/partprobe' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/partprobe'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/passwd' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/passwd'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/paste' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/paste'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/patch' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/patch'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/pgrep' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/pgrep'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/pidof' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/pidof'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/ping' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ping'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/ping6' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ping6'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/pipe_progress' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/pipe_progress'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/pivot_root' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/pivot_root'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/pkill' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/pkill'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/pmap' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/pmap'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/popmaildir' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/popmaildir'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/poweroff' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/poweroff'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/powertop' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/powertop'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/printenv' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/printenv'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/printf' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/printf'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/ps' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ps'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/pscan' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/pscan'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/pstree' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/pstree'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/pwd' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/pwd'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/pwdx' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/pwdx'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/raidautorun' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/raidautorun'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/rdate' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/rdate'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/rdev' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/rdev'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/readahead' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/readahead'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/readlink' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/readlink'
building '/nix/store/8l4mwprn2h7646r06mwf70agb0xyfzwc-generated-docbook.drv'...
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/readprofile' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/readprofile'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/realpath' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/realpath'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/reboot' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/reboot'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/reformime' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/reformime'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/remove-shell' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/remove-shell'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/renice' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/renice'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/reset' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/reset'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/resize' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/resize'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/resume' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/resume'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/rev' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/rev'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/rm' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/rm'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/rmdir' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/rmdir'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/rmmod' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/rmmod'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/route' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/route'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/rpm' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/rpm'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/rpm2cpio' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/rpm2cpio'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/rtcwake' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/rtcwake'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/run-init' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/run-init'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/run-parts' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/run-parts'
building '/nix/store/wn6fdmkvkfyqqkj6lhbc8wzvp2gbk8rx-groupadd.pam.drv'...
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/runlevel' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/runlevel'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/runsv' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/runsv'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/runsvdir' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/runsvdir'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/rx' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/rx'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/script' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/script'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/scriptreplay' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/scriptreplay'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/sed' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/sed'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/sendmail' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/sendmail'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/seq' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/seq'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/setarch' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/setarch'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/setconsole' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/setconsole'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/setfattr' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/setfattr'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/setfont' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/setfont'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/setkeycodes' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/setkeycodes'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/setlogcons' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/setlogcons'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/setpriv' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/setpriv'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/setserial' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/setserial'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/setsid' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/setsid'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/setuidgid' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/setuidgid'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/sh' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/sh'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/sha1sum' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/sha1sum'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/sha256sum' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/sha256sum'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/sha3sum' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/sha3sum'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/sha512sum' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/sha512sum'
building '/nix/store/m4f5m36yvd5236ldwb54km083j2iijqx-groupdel.pam.drv'...
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/showkey' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/showkey'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/shred' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/shred'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/shuf' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/shuf'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/slattach' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/slattach'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/sleep' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/sleep'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/smemcap' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/smemcap'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/softlimit' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/softlimit'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/sort' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/sort'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/split' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/split'
building '/nix/store/jival95vsnvzydjlq891x9n67dnk1vl4-groupmems.pam.drv'...
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/ssl_client' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ssl_client'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/start-stop-daemon' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/start-stop-daemon'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/stat' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/stat'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/strings' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/strings'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/stty' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/stty'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/su' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/su'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/sulogin' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/sulogin'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/sum' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/sum'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/sv' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/sv'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/svc' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/svc'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/svlogd' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/svlogd'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/svok' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/svok'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/swapoff' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/swapoff'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/swapon' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/swapon'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/switch_root' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/switch_root'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/sync' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/sync'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/sysctl' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/sysctl'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/syslogd' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/syslogd'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/tac' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/tac'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/tail' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/tail'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/tar' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/tar'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/taskset' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/taskset'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/tc' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/tc'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/tcpsvd' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/tcpsvd'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/tee' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/tee'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/telnet' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/telnet'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/telnetd' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/telnetd'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/test' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/test'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/tftp' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/tftp'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/tftpd' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/tftpd'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/time' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/time'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/timeout' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/timeout'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/top' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/top'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/touch' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/touch'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/tr' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/tr'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/traceroute' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/traceroute'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/traceroute6' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/traceroute6'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/true' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/true'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/truncate' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/truncate'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/tty' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/tty'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/ttysize' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ttysize'
building '/nix/store/yp4l2gn9l6r2q43bri9f90h59hgbbj54-groupmod.pam.drv'...
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/tunctl' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/tunctl'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/ubiattach' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ubiattach'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/ubidetach' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ubidetach'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/ubimkvol' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ubimkvol'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/ubirename' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ubirename'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/ubirmvol' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ubirmvol'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/ubirsvol' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ubirsvol'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/ubiupdatevol' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ubiupdatevol'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/udhcpc' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/udhcpc'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/udhcpd' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/udhcpd'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/udpsvd' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/udpsvd'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/uevent' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/uevent'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/umount' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/umount'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/uname' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/uname'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/unexpand' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/unexpand'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/uniq' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/uniq'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/unix2dos' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/unix2dos'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/unlink' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/unlink'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/unlzma' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/unlzma'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/unshare' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/unshare'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/unxz' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/unxz'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/unzip' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/unzip'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/uptime' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/uptime'
building '/nix/store/0l954mlvlkz5i8vq9qa1jbz5xa65ixlc-i3lock-color.pam.drv'...
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/users' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/users'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/usleep' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/usleep'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/uudecode' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/uudecode'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/uuencode' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/uuencode'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/vconfig' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/vconfig'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/vi' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/vi'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/vlock' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/vlock'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/volname' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/volname'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/w' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/w'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/wall' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/wall'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/watch' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/watch'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/watchdog' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/watchdog'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/wc' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/wc'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/wget' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/wget'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/which' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/which'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/who' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/who'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/whoami' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/whoami'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/whois' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/whois'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/xargs' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/xargs'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/xxd' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/xxd'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/xz' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/xz'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/xzcat' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/xzcat'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/yes' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/yes'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/zcat' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/zcat'
'/nix/store/fxpi8jd7wbvpyv2rsaywhaiq6y66h899-busybox-1.29.3/bin/zcip' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/zcip'
'/nix/store/psbrcf8lv9a6qp2rkwinghf1ya27bcvx-util-linux-2.32.1-bin/sbin/blkid' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/blkid'
building '/nix/store/pn85hyk52r1igfvix7gzkdn8irw711wh-i3lock.pam.drv'...
'/nix/store/6zvv2ylyvkvqrvy5qvc7v5xwh2yf05ms-lvm2-2.02.177/sbin/dmsetup' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/dmsetup'
'/nix/store/6zvv2ylyvkvqrvy5qvc7v5xwh2yf05ms-lvm2-2.02.177/sbin/lvm' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/lvm'
building '/nix/store/k1zhlxxnypg50cznhnlbhakifh5x84wz-login.pam.drv'...
'/nix/store/9yiwy4nm0rr0vkzrvvv543dvjv8w5zah-mdadm-4.0/sbin/mdadm' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/mdadm'
'/nix/store/9yiwy4nm0rr0vkzrvvv543dvjv8w5zah-mdadm-4.0/sbin/mdmon' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/mdmon'
'/nix/store/h3pzqhlqsfh3vads4f0m8abp6pjr45jx-systemd-239/lib/systemd/systemd-udevd' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/systemd-udevd'
'/nix/store/h3pzqhlqsfh3vads4f0m8abp6pjr45jx-systemd-239/bin/udevadm' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/udevadm'
'/nix/store/h3pzqhlqsfh3vads4f0m8abp6pjr45jx-systemd-239/lib/udev/ata_id' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ata_id'
'/nix/store/h3pzqhlqsfh3vads4f0m8abp6pjr45jx-systemd-239/lib/udev/cdrom_id' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/cdrom_id'
'/nix/store/h3pzqhlqsfh3vads4f0m8abp6pjr45jx-systemd-239/lib/udev/scsi_id' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/scsi_id'
'/nix/store/h3pzqhlqsfh3vads4f0m8abp6pjr45jx-systemd-239/lib/udev/v4l_id' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/v4l_id'
'/nix/store/myh2k3chr1nfp8i4clvpk8i30lnq2jlf-kmod-25/bin/kmod' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/kmod'
'/nix/store/kr262hz54khbgz1rl719dh0i9pgh5nlq-e2fsprogs-1.44.4-bin/sbin/e2fsck' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/e2fsck'
building '/nix/store/lw2avp2hm8ml8ggaaf76dizg31qsh4fn-nixos-manual-combined.drv'...
'/nix/store/kr262hz54khbgz1rl719dh0i9pgh5nlq-e2fsprogs-1.44.4-bin/sbin/tune2fs' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/tune2fs'
'/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/fsck.ext2' -> 'e2fsck'
'/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/fsck.ext3' -> 'e2fsck'
'/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/fsck.ext4' -> 'e2fsck'
'/nix/store/5qqhivc9d4dm3bwy0b96nc3z51l9fg57-btrfs-progs-4.15.1/bin/btrfs' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/btrfs'
'/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/btrfsck' -> 'btrfs'
'/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/fsck.btrfs' -> 'btrfsck'
'/nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27/lib/ld-linux-x86-64.so.2' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/lib/ld-linux-x86-64.so.2'
Copying libs for executable /nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/scsi_id
building '/nix/store/zqrxn3p47m4jx8wr9zq6a3jq9xy61a9l-passwd.pam.drv'...
building '/nix/store/8w4rax77q4yjhmrb4xy4c7n7mv57dg3f-polkit-1.pam.drv'...
'/nix/store/h3pzqhlqsfh3vads4f0m8abp6pjr45jx-systemd-239/lib/systemd/libsystemd-shared-239.so' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/lib/libsystemd-shared-239.so'
'/nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27/lib/libc-2.27.so' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/lib/libc.so.6'
'/nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27/lib/librt-2.27.so' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/lib/librt.so.1'
'/nix/store/hq033z40kv5649cic59q86l99x152gwp-libcap-2.25-lib/lib/libcap.so.2.25' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/lib/libcap.so.2'
'/nix/store/xbnwfn8dslrmq9w39k3a52bdvigwqx23-acl-2.2.52/lib/libacl.so.1.1.0' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/lib/libacl.so.1'
'/nix/store/kxjqgrjavwjsmll50p4f6y0yxnak2pfj-libgcrypt-1.8.3/lib/libgcrypt.so.20.2.3' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/lib/libgcrypt.so.20'
'/nix/store/mdm7f4mka3dqdkvj1nz8gckzzad1hqqq-iptables-1.6.2/lib/libip4tc.so.0.1.0' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/lib/libip4tc.so.0'
'/nix/store/dvkcysalycgsg3q8gqbd8vplag8kcy7d-libseccomp-2.3.3-lib/lib/libseccomp.so.2.3.3' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/lib/libseccomp.so.2'
'/nix/store/4c1yipr1m7na5ipf8snwa0hml08x7f01-libidn2-2.0.5/lib/libidn2.so.0.3.4' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/lib/libidn2.so.0'
'/nix/store/6v0w8pn91zqdm2ri7wgrlg3y16gqsbij-xz-5.2.4/lib/liblzma.so.5.2.4' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/lib/liblzma.so.5'
'/nix/store/7kc97ri2x89bdsg8wlf3hzzqjgpfpzmc-lz4-1.8.3/lib/liblz4.so.1.8.3' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/lib/liblz4.so.1'
'/nix/store/8gd9mslrhrmim2zf23s6jxhh9bsbxp4f-util-linux-2.32.1/lib/libblkid.so.1.1.0' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/lib/libblkid.so.1'
'/nix/store/8gd9mslrhrmim2zf23s6jxhh9bsbxp4f-util-linux-2.32.1/lib/libmount.so.1.1.0' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/lib/libmount.so.1'
'/nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27/lib/libpthread-2.27.so' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/lib/libpthread.so.0'
'/nix/store/gzxckycv7v43aa1pf0manyva5p58nd4m-attr-2.4.47/lib/libattr.so.1.1.0' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/lib/libattr.so.1'
'/nix/store/6rhi4s9wdi588kzdpwk9hqac4ngd2abc-libgpg-error-1.28/lib/libgpg-error.so.0.23.0' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/lib/libgpg-error.so.0'
'/nix/store/5qpr0bcgiijmw51vmwj1wz97zf9z8mks-libmnl-1.0.4/lib/libmnl.so.0.2.0' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/lib/libmnl.so.0'
'/nix/store/d5a6y1g88p22mh16820gvkk2wc0rss28-libnftnl-1.1.1/lib/libnftnl.so.7.3.0' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/lib/libnftnl.so.7'
'/nix/store/zzrr3cp783qp1vkkb8962b59m96asnh7-libunistring-0.9.10/lib/libunistring.so.2.1.0' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/lib/libunistring.so.2'
'/nix/store/8gd9mslrhrmim2zf23s6jxhh9bsbxp4f-util-linux-2.32.1/lib/libuuid.so.1.3.0' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/lib/libuuid.so.1'
Copying libs for executable /nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/mdadm
'/nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27/lib/libdl-2.27.so' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/lib/libdl.so.2'
Copying libs for executable /nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ata_id
building '/nix/store/8c7fqzlk8kisbm3zjs6z1d44kjmjzm9p-runuser-l.pam.drv'...
Copying libs for executable /nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/e2fsck
building '/nix/store/zf4xczkzgrxgylrsrpjb1rm1s1kjm6a8-screen.pam.drv'...
'/nix/store/zmhj7jpbq8ra2hiq08wk4jn3kc4b4iy8-e2fsprogs-1.44.4/lib/libext2fs.so.2.4' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/lib/libext2fs.so.2'
'/nix/store/zmhj7jpbq8ra2hiq08wk4jn3kc4b4iy8-e2fsprogs-1.44.4/lib/libcom_err.so.2.1' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/lib/libcom_err.so.2'
'/nix/store/zmhj7jpbq8ra2hiq08wk4jn3kc4b4iy8-e2fsprogs-1.44.4/lib/libe2p.so.2.3' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/lib/libe2p.so.2'
Copying libs for executable /nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/mdmon
Copying libs for executable /nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/cdrom_id
Copying libs for executable /nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/systemd-udevd
building '/nix/store/h90a563gqdq7ckw2kiav9l4zcdhgz2bj-stage-2-init.sh.drv'...
'/nix/store/myh2k3chr1nfp8i4clvpk8i30lnq2jlf-kmod-25/lib/libkmod.so.2.3.3' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/lib/libkmod.so.2'
Copying libs for executable /nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/dmsetup
building '/nix/store/jqixvhmy3gnivyivbipaclal34vf8z11-su.pam.drv'...
'/nix/store/6zvv2ylyvkvqrvy5qvc7v5xwh2yf05ms-lvm2-2.02.177/lib/libdevmapper.so.1.02' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/lib/libdevmapper.so.1.02'
'/nix/store/6ki5l1kv42ra4g8shzd7p4pmqnarphn4-systemd-239-lib/lib/libudev.so.1.6.11' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/lib/libudev.so.1'
'/nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27/lib/libm-2.27.so' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/lib/libm.so.6'
Copying libs for executable /nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/kmod
Copying libs for executable /nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/v4l_id
building '/nix/store/2dlqjwmkhacv3i8zkcp8qvpdpp6jvkx8-sudo.pam.drv'...
Copying libs for executable /nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/tune2fs
building '/nix/store/9ln7sbvzpa8936k3xpsk05dcrbzp2z51-systemd-user.pam.drv'...
Copying libs for executable /nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/busybox
'/nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27/lib/libresolv-2.27.so' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/lib/libresolv.so.2'
Copying libs for executable /nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/blkid
Copying libs for executable /nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/btrfs
building '/nix/store/04gfpw6giilshzfj47qnb15cgkal322n-tlp.drv'...
'/nix/store/bv6znzsv2qkbcwwa251dx7n5dshz3nr3-zlib-1.2.11/lib/libz.so.1.2.11' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/lib/libz.so.1'
'/nix/store/svnh1xzzfhjn1qr4llbgpj2z2qx1jcz5-lzo-2.10/lib/liblzo2.so.2.0.0' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/lib/liblzo2.so.2'
'/nix/store/fhhjvgq54dysl3cldx63h45n88mrwzai-zstd-1.3.5/lib/libzstd.so.1.3.5' -> '/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/lib/libzstd.so.1'
Copying libs for executable /nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/lvm

manual-combined.xml validates
Copying libs for executable /nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/udevadm
Copying libs for executable /nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/lib/ld-linux-x86-64.so.2
/nix/store/vwvrqj0fh3qbb7ycgnsqis41qkbavdkl-find-libs/bin/find-libs: line 19: left: unbound variable

man-pages-combined.xml validates
stripping (with command strip and flags -s) in /nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/lib  /nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin
building '/nix/store/xy4l7i37zxspl566i5mxh4jslcr90cyr-udev-rules.drv'...
Adding rules for package /nix/store/9yiwy4nm0rr0vkzrvvv543dvjv8w5zah-mdadm-4.0
building '/nix/store/7flkdsy650j97pjzxbd3zascxvz1zj5d-unit-dhcpcd.service.drv'...
Copying /nix/store/9yiwy4nm0rr0vkzrvvv543dvjv8w5zah-mdadm-4.0/lib/udev/rules.d/63-md-raid-arrays.rules to /nix/store/0brl148qkwj6jcr1k5bs5cw24hmi9gmi-udev-rules/63-md-raid-arrays.rules
Copying /nix/store/9yiwy4nm0rr0vkzrvvv543dvjv8w5zah-mdadm-4.0/lib/udev/rules.d/64-md-raid-assembly.rules to /nix/store/0brl148qkwj6jcr1k5bs5cw24hmi9gmi-udev-rules/64-md-raid-assembly.rules
Adding rules for package /nix/store/6zvv2ylyvkvqrvy5qvc7v5xwh2yf05ms-lvm2-2.02.177
Copying /nix/store/6zvv2ylyvkvqrvy5qvc7v5xwh2yf05ms-lvm2-2.02.177/lib/udev/rules.d/10-dm.rules to /nix/store/0brl148qkwj6jcr1k5bs5cw24hmi9gmi-udev-rules/10-dm.rules
Copying /nix/store/6zvv2ylyvkvqrvy5qvc7v5xwh2yf05ms-lvm2-2.02.177/lib/udev/rules.d/11-dm-lvm.rules to /nix/store/0brl148qkwj6jcr1k5bs5cw24hmi9gmi-udev-rules/11-dm-lvm.rules
Copying /nix/store/6zvv2ylyvkvqrvy5qvc7v5xwh2yf05ms-lvm2-2.02.177/lib/udev/rules.d/13-dm-disk.rules to /nix/store/0brl148qkwj6jcr1k5bs5cw24hmi9gmi-udev-rules/13-dm-disk.rules
Copying /nix/store/6zvv2ylyvkvqrvy5qvc7v5xwh2yf05ms-lvm2-2.02.177/lib/udev/rules.d/95-dm-notify.rules to /nix/store/0brl148qkwj6jcr1k5bs5cw24hmi9gmi-udev-rules/95-dm-notify.rules
Adding rules for package /nix/store/pn9zmj5nx4gn183liwm1kg2spqhjyq9b-bcache-tools-1.0.7
Copying /nix/store/pn9zmj5nx4gn183liwm1kg2spqhjyq9b-bcache-tools-1.0.7/lib/udev/rules.d/69-bcache.rules to /nix/store/0brl148qkwj6jcr1k5bs5cw24hmi9gmi-udev-rules/69-bcache.rules
Adding rules for package /nix/store/2r2n848vyfz9dcsnljll1i1gwd2bdipl-libinput-1.11.3
Copying /nix/store/2r2n848vyfz9dcsnljll1i1gwd2bdipl-libinput-1.11.3/lib/udev/rules.d/80-libinput-device-groups.rules to /nix/store/0brl148qkwj6jcr1k5bs5cw24hmi9gmi-udev-rules/80-libinput-device-groups.rules
Copying /nix/store/2r2n848vyfz9dcsnljll1i1gwd2bdipl-libinput-1.11.3/lib/udev/rules.d/90-libinput-model-quirks.rules to /nix/store/0brl148qkwj6jcr1k5bs5cw24hmi9gmi-udev-rules/90-libinput-model-quirks.rules
Adding rules for package /nix/store/0qk8p2wdxvkfrx4hxp5m112zj2m7vrp9-udisks-2.8.0
Copying /nix/store/0qk8p2wdxvkfrx4hxp5m112zj2m7vrp9-udisks-2.8.0/lib/udev/rules.d/80-udisks2.rules to /nix/store/0brl148qkwj6jcr1k5bs5cw24hmi9gmi-udev-rules/80-udisks2.rules
Adding rules for package /nix/store/ph2kn5wb5df45bnqg2shg9lf52aciagf-extra-udev-rules
Copying /nix/store/ph2kn5wb5df45bnqg2shg9lf52aciagf-extra-udev-rules/etc/udev/rules.d/99-local.rules to /nix/store/0brl148qkwj6jcr1k5bs5cw24hmi9gmi-udev-rules/99-local.rules
Adding rules for package /nix/store/99fw60mm1y5r81d1nvy671sqacwgidcs-extra-hwdb-file
Adding rules for package /nix/store/rd6gmdivz7isg2wbh39lk58gdrvc5ibz-tlp-1.1
Copying /nix/store/rd6gmdivz7isg2wbh39lk58gdrvc5ibz-tlp-1.1/lib/udev/rules.d/85-tlp.rules to /nix/store/0brl148qkwj6jcr1k5bs5cw24hmi9gmi-udev-rules/85-tlp.rules
Checking that all programs called by relative paths in udev rules exist in /nix/store/h3pzqhlqsfh3vads4f0m8abp6pjr45jx-systemd-239/lib/udev... OK
Checking that all programs called by absolute paths in udev rules exist... OK
building '/nix/store/pqr6nr0874wf5sw109jyg9szh8x036vr-manual-olinkdb.drv'...
building '/nix/store/n8bdjh0n0x9f67fmynkr2jkhynswi4p9-unit-firewall.service.drv'...
building '/nix/store/kd3ragmxj06mgvkhxm0vr1v0zxsl7j79-unit-nix-daemon.service.drv'...
patching /nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/scsi_id...
warning: working around a Linux kernel bug by creating a hole of 2097152 bytes in ‘/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/scsi_id’
patching /nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/mdadm...
patching /nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ata_id...
warning: working around a Linux kernel bug by creating a hole of 2097152 bytes in ‘/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/ata_id’
patching /nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/e2fsck...
patching /nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/mdmon...
patching /nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/cdrom_id...
warning: working around a Linux kernel bug by creating a hole of 2097152 bytes in ‘/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/cdrom_id’
patching /nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/systemd-udevd...
warning: working around a Linux kernel bug by creating a hole of 2097152 bytes in ‘/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/systemd-udevd’
patching /nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/dmsetup...
warning: working around a Linux kernel bug by creating a hole of 2105344 bytes in ‘/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/dmsetup’
patching /nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/kmod...
patching /nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/v4l_id...
warning: working around a Linux kernel bug by creating a hole of 2097152 bytes in ‘/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/v4l_id’
patching /nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/tune2fs...
patching /nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/busybox...
patching /nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/blkid...
patching /nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/btrfs...
patching /nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/lvm...
warning: working around a Linux kernel bug by creating a hole of 4423680 bytes in ‘/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/lvm’
patching /nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/udevadm...
warning: working around a Linux kernel bug by creating a hole of 2097152 bytes in ‘/nix/store/f8cwagryfrfhmdc4gxm2crnsjsa2jmix-extra-utils/bin/udevadm’
testing patched programs...
hello world
239
mdadm - v4.0 - 2017-01-09
btrfs-progs v4.15.1
copying path '/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules' from 'https://cache.nixos.org'...
building '/nix/store/3ha17dfbip3s368jvbb8br2ql3mp5n26-unit-nscd.service.drv'...
building '/nix/store/cnlqhizy98z25kvqh42skh1g7p31v1pv-udev-rules.drv'...
building '/nix/store/9j7alhn1bp5s9knqrl4z6cjd5q5shcyw-unit-script-post-resume-start.drv'...
building '/nix/store/pcwn5s132p8l0mpq06ixhlwvcd5l2022-kernel-modules-shrunk.drv'...
building '/nix/store/qc4ijs7llvrr5rz4xvq0qd7va4kgqr2n-unit-systemd-modules-load.service.drv'...
'/nix/store/h3pzqhlqsfh3vads4f0m8abp6pjr45jx-systemd-239/lib/udev/rules.d/60-cdrom_id.rules' -> '/nix/store/znqz2s0w1mv87x4nai02m028gi23m2cs-udev-rules/60-cdrom_id.rules'
'/nix/store/h3pzqhlqsfh3vads4f0m8abp6pjr45jx-systemd-239/lib/udev/rules.d/60-persistent-storage.rules' -> '/nix/store/znqz2s0w1mv87x4nai02m028gi23m2cs-udev-rules/60-persistent-storage.rules'
'/nix/store/h3pzqhlqsfh3vads4f0m8abp6pjr45jx-systemd-239/lib/udev/rules.d/80-drivers.rules' -> '/nix/store/znqz2s0w1mv87x4nai02m028gi23m2cs-udev-rules/80-drivers.rules'
'/nix/store/6zvv2ylyvkvqrvy5qvc7v5xwh2yf05ms-lvm2-2.02.177/lib/udev/rules.d/10-dm.rules' -> '/nix/store/znqz2s0w1mv87x4nai02m028gi23m2cs-udev-rules/10-dm.rules'
'/nix/store/6zvv2ylyvkvqrvy5qvc7v5xwh2yf05ms-lvm2-2.02.177/lib/udev/rules.d/11-dm-lvm.rules' -> '/nix/store/znqz2s0w1mv87x4nai02m028gi23m2cs-udev-rules/11-dm-lvm.rules'
'/nix/store/6zvv2ylyvkvqrvy5qvc7v5xwh2yf05ms-lvm2-2.02.177/lib/udev/rules.d/13-dm-disk.rules' -> '/nix/store/znqz2s0w1mv87x4nai02m028gi23m2cs-udev-rules/13-dm-disk.rules'
'/nix/store/6zvv2ylyvkvqrvy5qvc7v5xwh2yf05ms-lvm2-2.02.177/lib/udev/rules.d/95-dm-notify.rules' -> '/nix/store/znqz2s0w1mv87x4nai02m028gi23m2cs-udev-rules/95-dm-notify.rules'
'/nix/store/9yiwy4nm0rr0vkzrvvv543dvjv8w5zah-mdadm-4.0/lib/udev/rules.d/63-md-raid-arrays.rules' -> '/nix/store/znqz2s0w1mv87x4nai02m028gi23m2cs-udev-rules/63-md-raid-arrays.rules'
'/nix/store/9yiwy4nm0rr0vkzrvvv543dvjv8w5zah-mdadm-4.0/lib/udev/rules.d/64-md-raid-assembly.rules' -> '/nix/store/znqz2s0w1mv87x4nai02m028gi23m2cs-udev-rules/64-md-raid-assembly.rules'
'/nix/store/pn9zmj5nx4gn183liwm1kg2spqhjyq9b-bcache-tools-1.0.7/lib/udev/rules.d/69-bcache.rules' -> '/nix/store/znqz2s0w1mv87x4nai02m028gi23m2cs-udev-rules/69-bcache.rules'
building '/nix/store/gdgq5x4wwc0vpkffkxb2k2bw23x11scv-unit-post-resume.service.drv'...
building '/nix/store/8jdi6634c8d0bbw3fqvypyviiir3s0nf-unit-systemd-sysctl.service.drv'...
kernel version is 4.18.14
root module: md_mod
root module: raid0
root module: raid1
root module: raid10
root module: raid456
root module: ext2
root module: ext4
root module: ahci
root module: sata_nv
root module: sata_via
root module: sata_sis
root module: sata_uli
root module: ata_piix
root module: pata_marvell
root module: sd_mod
root module: sr_mod
building '/nix/store/cnksl3aagxwryz1krl9kd1vjiamj4a6l-unit-systemd-timedated.service.drv'...
root module: mmc_block
root module: uhci_hcd
root module: ehci_hcd
root module: ehci_pci
root module: ohci_hcd
root module: ohci_pci
root module: xhci_hcd
root module: xhci_pci
root module: usbhid
root module: hid_generic
root module: hid_lenovo
root module: hid_apple
root module: hid_roccat
root module: hid_logitech_hidpp
root module: hid_logitech_dj
root module: pcips2
root module: atkbd
root module: i8042
root module: rtc_cmos
root module: i915
root module: btrfs
root module: crc32c
root module: dm_mod
closure:
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/md/md-mod.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/md/raid0.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/md/raid1.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/md/raid10.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/lib/raid6/raid6_pq.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/crypto/async_tx/async_tx.ko.xz
building '/nix/store/rsckb1kpf8qwnsxbgnxmf6gqc7xnlclx-unit-systemd-timesyncd.service.drv'...
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/crypto/xor.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/crypto/async_tx/async_xor.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/crypto/async_tx/async_pq.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/arch/x86/crypto/crc32c-intel.ko.xz
building '/nix/store/5nnh176vr4is76pa9bd3w7xrz10paxzx-unit-systemd-udevd.service.drv'...
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/crypto/crc32c_generic.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/lib/libcrc32c.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/crypto/async_tx/async_memcpy.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/crypto/async_tx/async_raid6_recov.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/md/raid456.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/fs/mbcache.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/fs/ext2/ext2.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/fs/crypto/fscrypto.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/fs/jbd2/jbd2.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/lib/crc16.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/fs/ext4/ext4.ko.xz
building '/nix/store/6q7x0l4y3zmyj5vci7vmpz7gaccqqvk6-unit-tlp-sleep.service.drv'...
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/scsi/scsi_mod.ko.xz
building '/nix/store/1qmqnhqg2mgh27s8z795nwxxgafdigzl-unit-tlp.service.drv'...
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/ata/libata.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/ata/libahci.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/ata/ahci.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/ata/sata_nv.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/ata/sata_via.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/ata/pata_sis.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/ata/sata_sis.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/ata/sata_uli.ko.xz
building '/nix/store/xgprvi6j64kx7nl99d6n7yilyxavx1bk-useradd.pam.drv'...
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/ata/ata_piix.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/ata/pata_marvell.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/scsi/sd_mod.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/cdrom/cdrom.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/scsi/sr_mod.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/mmc/core/mmc_core.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/mmc/core/mmc_block.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/usb/common/usb-common.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/usb/core/usbcore.ko.xz
building '/nix/store/y0xq2ysv0bnsygqrqlwn99d1kijii2mf-userdel.pam.drv'...
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/usb/host/ehci-hcd.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/usb/host/ehci-pci.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/usb/host/uhci-hcd.ko.xz
building '/nix/store/sb7ni07v7h4xs9cghsbq21d3xa0zw5bd-usermod.pam.drv'...
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/usb/host/ohci-hcd.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/usb/host/ohci-pci.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/usb/host/xhci-hcd.ko.xz
building '/nix/store/arr79pdbb5zhh88d2q97rcqxd9gi1wis-vconsole.conf.drv'...
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/usb/host/xhci-pci.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/hid/hid.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/hid/usbhid/usbhid.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/hid/hid-generic.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/leds/led-class.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/hid/hid-lenovo.ko.xz
building '/nix/store/sa38d2k5m6mfmi1b8bkqqr0nhwwydyac-vlock.pam.drv'...
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/hid/hid-apple.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/hid/hid-roccat.ko.xz
building '/nix/store/2c3j12zf7j8n4r0ixg3jnfjv1120qnwd-xlock.pam.drv'...
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/hid/hid-logitech-hidpp.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/hid/hid-logitech-dj.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/input/serio/serio.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/input/serio/pcips2.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/input/serio/libps2.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/input/keyboard/atkbd.ko.xz
building '/nix/store/z8lbna2xx0hpxwq5zp2iqc7kj0arqkz5-unit-systemd-vconsole-setup.service.drv'...
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/input/serio/i8042.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/rtc/rtc-cmos.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/i2c/i2c-core.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/video/fbdev/core/sysimgblt.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/video/fbdev/core/sysfillrect.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/video/fbdev/core/syscopyarea.ko.xz
building '/nix/store/ghhl2369m39h6j937s710mg872gkhri6-xscreensaver.pam.drv'...
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/video/fbdev/core/fb_sys_fops.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/i2c/algos/i2c-algo-bit.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/char/agp/agpgart.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/char/agp/intel-gtt.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/gpu/drm/drm.ko.xz
Writing /nix/store/0b0dnsl100xmfn7rv314k6yk8bligkfm-manual-olinkdb/manual.db for book(book-nixos-manual)
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/gpu/drm/drm_kms_helper.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/acpi/video.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/gpu/drm/i915/i915.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/lib/xxhash.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/lib/zstd/zstd_compress.ko.xz
building '/nix/store/m4cdjrgpj4ycgrbvfdaf1mpxhwv3zxiq-nixos-manpages.drv'...
building '/nix/store/aivr67gpjb7gixnhj0gs0g9g9qx61ali-nixos-manual.drv'...
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/lib/zstd/zstd_decompress.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/fs/btrfs/btrfs.ko.xz
/nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/md/dm-mod.ko.xz
firmware for /nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/gpu/drm/i915/i915.ko.xz: i915/bxt_dmc_ver1_07.bin
firmware for /nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/gpu/drm/i915/i915.ko.xz: i915/skl_dmc_ver1_27.bin
firmware for /nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/gpu/drm/i915/i915.ko.xz: i915/kbl_dmc_ver1_04.bin
firmware for /nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/gpu/drm/i915/i915.ko.xz: i915/cnl_dmc_ver1_07.bin
firmware for /nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/gpu/drm/i915/i915.ko.xz: i915/glk_dmc_ver1_04.bin
firmware for /nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/gpu/drm/i915/i915.ko.xz: i915/kbl_guc_ver9_39.bin
firmware for /nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/gpu/drm/i915/i915.ko.xz: i915/bxt_guc_ver9_29.bin
firmware for /nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/gpu/drm/i915/i915.ko.xz: i915/skl_guc_ver9_33.bin
firmware for /nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/gpu/drm/i915/i915.ko.xz: i915/kbl_huc_ver02_00_1810.bin
firmware for /nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/gpu/drm/i915/i915.ko.xz: i915/bxt_huc_ver01_07_1398.bin
firmware for /nix/store/ayjczjsrv6b7808bcf9l70ggzywgyn8l-kernel-modules/lib/modules/4.18.14/kernel/drivers/gpu/drm/i915/i915.ko.xz: i915/skl_huc_ver01_07_1398.bin
depmod: WARNING: could not open /nix/store/2gj01zacap6hkcddfw62563i1x7nyinm-kernel-modules-shrunk/lib/modules/4.18.14/modules.order: No such file or directory
depmod: WARNING: could not open /nix/store/2gj01zacap6hkcddfw62563i1x7nyinm-kernel-modules-shrunk/lib/modules/4.18.14/modules.builtin: No such file or directory
building '/nix/store/jj0vpzd3fvh0iwzljjsr40xz406i3zi7-stage-1-init.sh.drv'...
checking syntax
building '/nix/store/c7gn5k20z234vccil7d32wnvbj9mqij9-initrd.drv'...
82147 blocks
Writing options.html for appendix(ch-options)
Writing release-notes.html for appendix(ch-release-notes)
Writing index.html for book(book-nixos-manual)
building '/nix/store/lhiygsgmfcg0gix5svfpcvg1lp98l2qh-nixos-help.drv'...
Note: Writing /nix/store/0pvn2x8wy24s442cng4iqvgsc27v6wpn-nixos-manpages/share/man/man5/configuration.nix.5
Note: Writing /nix/store/0pvn2x8wy24s442cng4iqvgsc27v6wpn-nixos-manpages/share/man/man8/nixos-build-vms.8
Note: Writing /nix/store/0pvn2x8wy24s442cng4iqvgsc27v6wpn-nixos-manpages/share/man/man8/nixos-generate-config.8
Note: Writing /nix/store/0pvn2x8wy24s442cng4iqvgsc27v6wpn-nixos-manpages/share/man/man8/nixos-install.8
Note: Writing /nix/store/0pvn2x8wy24s442cng4iqvgsc27v6wpn-nixos-manpages/share/man/man8/nixos-enter.8
Note: Writing /nix/store/0pvn2x8wy24s442cng4iqvgsc27v6wpn-nixos-manpages/share/man/man8/nixos-option.8
Note: Writing /nix/store/0pvn2x8wy24s442cng4iqvgsc27v6wpn-nixos-manpages/share/man/man8/nixos-rebuild.8
Note: Writing /nix/store/0pvn2x8wy24s442cng4iqvgsc27v6wpn-nixos-manpages/share/man/man8/nixos-version.8
building '/nix/store/xwppvhwbrwzbssc37chhw03gcsq3281f-system-path.drv'...
collision between `/nix/store/h3pzqhlqsfh3vads4f0m8abp6pjr45jx-systemd-239/sbin/resolvconf' and `/nix/store/6rnjva0v7diwwn747ccbvmglib1dqgv8-openresolv-3.9.0/sbin/resolvconf'
collision between `/nix/store/h3pzqhlqsfh3vads4f0m8abp6pjr45jx-systemd-239/bin/resolvconf' and `/nix/store/6rnjva0v7diwwn747ccbvmglib1dqgv8-openresolv-3.9.0/bin/resolvconf'
created 7441 symlinks in user environment
building '/nix/store/8d35rliw6867bk2p6b1kzirahqssm4lq-dbus-1.drv'...
building '/nix/store/8v4hv7ag527cr9fvl9lzwpv96hc816l8-unit-polkit.service.drv'...
building '/nix/store/c1mr6f1l8cjm5ld3sq89hqqxpvd4g2w4-unit-systemd-fsck-.service.drv'...
building '/nix/store/5i4fmccwasapy6ngzp7mj0bbw123z8nr-unit-dbus.service.drv'...
building '/nix/store/5vjp7z73j65m6xi0z0zhgs6ay2f17k57-unit-dbus.service.drv'...
building '/nix/store/06b2bm7488xfvqja1ha8jiix77y9h4vn-system-units.drv'...
building '/nix/store/42v3mbz5yag8f54lqcspxqg1xjy5wav8-user-units.drv'...
building '/nix/store/7i6h7kfzwdrc2ld2aggln0rsppbyp7ik-etc.drv'...
building '/nix/store/3pxgcbj0p749qv1j9nl0hkpy0gw5h794-nixos-system-nixos-18.09.932.09195057114.drv'...
building '/nix/store/0w2mxr9m1qcbr1kcsh7vkhqnrlazkpn5-references.nix.drv'...
trace: replace-dependency.nix: Derivation /nix/store/91n1h6624m9345zdcik43w6w9ij3145y-nixos-system-nixos-18.09.932.09195057114 does not depend on /nix/store/3kswlfsmiy4xsdz3nm3qibsvb3kvvaci-alsa-lib-1.1.6
warning: there are multiple derivations named 'vlc-3.0.4'; using the first one
installing 'vlc-3.0.4'
building '/nix/store/2gl0si4smmjkc513vk5hzy21f93q7jxk-user-environment.drv'...
created 5648 symlinks in user environment
```
### Steps to reproduce

`$ nix-env -i vlc`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.76, NixOS, 18.09.932.09195057114 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(davidak): `""`
 - channels(root): `"nixos-18.09.932.09195057114, nixos-hardware, nixos-unstable-19.03pre155751.45a419ab5a2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50253
