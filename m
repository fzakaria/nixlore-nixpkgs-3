From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "nixos-rebuild boot" cannot build the init ram disk
Date: Mon, 05 Mar 2018 11:54:25 +0000
Message-ID: <36336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36336
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My attempts to build nixos-18.03pre130719 (a66ce38acea) fails with an error trying to build the init ram disk:

~~~
downloading Nix expressions from ‘https://d3g5gsiof5omrk.cloudfront.net/nixos/unstable/nixos-18.03pre130719.a66ce38acea/nixexprs.tar.xz’...
unpacking channels...
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/00v2qazzyj7m1dw92i7lcscha01887n6-polkit-1.pam.drv
  /nix/store/15hai5367h0vfvkhd69ck5bmf5xzll6w-sshd.pam.drv
  /nix/store/b2c34pwj3klgfwh40l9d5znrjawh0l82-unit-script.drv
  /nix/store/1dgd0qcflprdqwwjxa8ib14wswll28vd-unit-nixos-upgrade.service.drv
  /nix/store/3lhfp9l3njdysh12p22a2jj8dl6l9j78-unit-colord.service.drv
  /nix/store/3w5drny7is6146lymnmzr1dc5273dd7q-unit-cron.service.drv
  /nix/store/l7pm0vyqg1a5zqc7bqwspipqj64w09pq-unit-script.drv
  /nix/store/589pw76q1hlc56n2zlhcvj2hzkrm8wz9-unit-nix-gc.service.drv
  /nix/store/6qyiil53b30ynn7z43x2ap5fl4j547ar-unit-systemd-journal-flush.service.drv
  /nix/store/734fzj671vkilm2z4v540r4qq57722c5-unit-sshd.service.drv
  /nix/store/7bg4x0k6v0ix92cqbs1xjs4xrd92gxap-unit-taskserver-ca.service.drv
  /nix/store/7bjv3zsm8frp85x57zmdc3p0r7906dj1-unit-network-addresses-enp4s0.service.drv
  /nix/store/7k4chl73yw3mrn3zvq8avn6zh8cfhs7w-unit-systemd-random-seed.service.drv
  /nix/store/7v4fmb92p46ck9n6317gaw9xqkw9nr1n-system-path.drv
  /nix/store/88wx4ajqz9g497gq1si3q4ba78j2c778-unit-getty-.service.drv
  /nix/store/8fabwxh73vrnbbdms7a9jz9ra1ab8ffz-unit-user-.service.drv
  /nix/store/8l52lzqdpgv5yj1hwggmgv4ziq7ncsvx-passwd.pam.drv
  /nix/store/9bv85cbhaz7hld4hw3zmlsvbjnac379j-unit-mdadm-grow-continue-.service.drv
  /nix/store/9fz2bi4pddiyjnv30gva663qnf3i6rhx-slimlock.pam.drv
  /nix/store/9w9vd588jlgqk07mg6qayw5aw5qz4id2-xlock.pam.drv
  /nix/store/a5m38rc4s8pfvvzxkw407lagyw10qmj5-unit-audit.service.drv
  /nix/store/ailqcggrzlk8plpq8nvjdx9cm0ldxq3y-unit-network-setup.service.drv
  /nix/store/ajwa872lr9zyzaascmfrkr5vjapl6y24-unit-firewall.service.drv
  /nix/store/av5xrgy9l7x8rw6hf69i0alj7g2zrrkr-unit-systemd-logind.service.drv
  /nix/store/bvdkj6xp76w5fsnlx985ac3z5wdvz6sy-unit-systemd-sysctl.service.drv
  /nix/store/djvqh1vwfjdkik476js83w4w294anhik-unit-openvpn-suse.service.drv
  /nix/store/dxqvnnn97arasmay504kh99vici6pajc-unit-systemd-journald.service.drv
  /nix/store/fgrqq3gy0l7a7svid855d0q0yxflazsb-unit-container-getty-.service.drv
  /nix/store/gbgzs44xkr20r5g72f56ygq6kr54dkyv-unit-systemd-timedated.service.drv
  /nix/store/gpshdpg2b34k6ha6xvbmpr8w0cflnvrk-unit-network-link-enp4s0.service.drv
  /nix/store/x8cqim324b3g8bzmhzjzsi8va4a9j02a-unit-script.drv
  /nix/store/gwsifdkni3qcdv4r4s9m1l53c63y3bqr-unit-cups.service.drv
  /nix/store/h5h09l7lss03lmrnfbfp0mr9gmm572d6-unit-systemd-user-sessions.service.drv
  /nix/store/hcslc70pi2syk5hwfl8hh0df9v0m8y5h-unit-systemd-modules-load.service.drv
  /nix/store/ii6ipxw9fprxs0ssymqivc94qqmwsxij-unit-nix-optimise.service.drv
  /nix/store/isf0j9abb5dmlj03vif4xn5dbskngk4v-unit-systemd-remount-fs.service.drv
  /nix/store/jgg4h5bl29axxf7s1qdgl24k7v1lsvxa-unit-prepare-kexec.service.drv
  /nix/store/jp2cm7ik4a3wf6wrfhq9gjgiilsg2s3n-unit-save-hwclock.service.drv
  /nix/store/jsiq2s6jbwz21b85zdk90dhwq8nq2j3d-unit-polkit.service.drv
  /nix/store/jvyqi7a8lfvrcdd5r185cj8lr152kd6q-unit-taskserver.service.drv
  /nix/store/r6jrf2wlzndzpliv15dpvilgsyzpmkwh-unit-script.drv
  /nix/store/kc5kbqqha6maygfwp0ab62ay6w37y0br-unit-container-.service.drv
  /nix/store/kcbvzgd7y5a7pqgr3r4y8zna7qi63ya4-unit-udisks2.service.drv
  /nix/store/lck0yxixbppqrawxq633av62qvd6rm2i-unit-network-local-commands.service.drv
  /nix/store/lsw966jfjwc8jvh5y20lx260g3rzashb-unit-smartd.service.drv
  /nix/store/ish1sl0f84aybaq4kdk5fdy9d80lfqgk-unit-script.drv
  /nix/store/lx346hsd2kqfx40nxrm57nzh9kds0r09-unit-docker-prune.service.drv
  /nix/store/makl4jfpp1ci6j98f29hqc3favj0rh6j-unit-systemd-backlight-.service.drv
  /nix/store/mr7hjv1mih298wai3gbsx0948rrs2ywg-unit-postfix.service.drv
  /nix/store/p2yhlvipidwh4c12wg3hcf9p2cd53ypc-unit-mdmon-.service.drv
  /nix/store/p45z8v9ilqif7y046arfywpcigr2kihp-unit-nscd.service.drv
  /nix/store/pcx8ybchjbvlhvjwigffpyr0j1s3vagh-unit-systemd-update-utmp.service.drv
  /nix/store/qc0zmfvxfh6gmb9jq0q01r69d49qbk24-unit-taskserver-init.service.drv
  /nix/store/qwg0r6bsal9xivbmkh1mc7fbr18clz1w-unit-systemd-fsck-.service.drv
  /nix/store/r8dngn8syh2z9gffyg11fsw3r55pq89z-unit-packagekit.service.drv
  /nix/store/sck3cihlqhjl2m250jpi1inng9fny9b9-unit-systemd-udevd.service.drv
  /nix/store/syr0hdpd52wlvm2rfcij3l711s9jag0r-unit-systemd-vconsole-setup.service.drv
  /nix/store/v6zk748hydzxpvg1jk22v11fpadmxjs1-unit-systemd-timesyncd.service.drv
  /nix/store/vzakawf23z58kw4z1v9d6fj5bzzg28an-dbus-1.drv
  /nix/store/vz594v8fn7yv1fag6lip7zp34lq05vrc-unit-dbus.service.drv
  /nix/store/wbgdqz0xm568qi4pn02zjxqpxmjg9k51-unit-nix-daemon.service.drv
  /nix/store/wlbn70w65nsmgs106a15nndc9bgf29b7-unit-rngd.service.drv
  /nix/store/dikra2j1x10mgr111kkzk0vp459sbisw-xserver.conf.drv
  /nix/store/i9ikgws3k1nf0anpqpqh4kr0cbs7mfkc-xsession.drv
  /nix/store/lacwyqjkdvl8j5q56nmf44xdx42wz63h-desktops.drv
  /nix/store/csr5zsx3zzbj9n2445zwaqb3xa7wrr6q-slim.cfg.drv
  /nix/store/lsx0jci2qw566qxdpqg2byk38hm6f6px-unit-script.drv
  /nix/store/x9b44x9pi39ljp1694qigg18pnfjlnhq-unit-display-manager.service.drv
  /nix/store/xjwpaq5rsm0z83fmbdadp2r5iqjbkcp5-unit-docker.service.drv
  /nix/store/y7fbjhn2nl132znn4wrkbxpixl2wwbl3-unit-serial-getty-.service.drv
  /nix/store/z2dj90sb84r87hivv1jj2d5lsz300p9b-unit-systemd-binfmt.service.drv
  /nix/store/zb4kbjj5msgsk333mcz229zagjny56hm-unit-mdadm-shutdown.service.drv
  /nix/store/a6q62w6lk0k7bz3m4cryv5zhph3gfwpc-system-units.drv
  /nix/store/ab89b2w5d2wfbkc3037s1ahzlih5jdy2-usermod.pam.drv
  /nix/store/bi1n1f7hwa80amg3c88jqm55ll0319yd-useradd.pam.drv
  /nix/store/biwr00115mx0vmk7h297qxzc9shxqhzn-runuser-l.pam.drv
  /nix/store/d3qcd0yx569fzh8x88ac617syzpaqcsl-slim.pam.drv
  /nix/store/jjik5p0dxmz8la5hml37sr1vnifrhgav-systemd-user.pam.drv
  /nix/store/jw1sw273xc6jr5xm9pwbaxqj2fx6zpn9-vlock.pam.drv
  /nix/store/nn8iyqy27hwih94br8vjai36rhlj36dc-screen.pam.drv
  /nix/store/qm1fjrqhzlznh23r6wm5njixkip06pdc-su.pam.drv
  /nix/store/vbkqiqvh9vxjiykqhpv8si6pvzy4nzjn-userdel.pam.drv
  /nix/store/xmvv9acrg15wznskwkwxfmrsi499a6c8-sudo.pam.drv
  /nix/store/zai348j3rgjqhkcxi20hqm2m8wrzvrbh-xscreensaver.pam.drv
  /nix/store/fjv9jxiysfdhabwzva9cavn30m3h21x3-unit-pulseaudio.service.drv
  /nix/store/zxjb7hf109cv142w8rv4nnw462jhb2xy-user-units.drv
  /nix/store/a6hmv8jka8ssgvsyls82r81mdw9jxzim-etc.drv
  /nix/store/g7nwzjjm5hl127y8hh7mi2sv8f2wwjdb-closure-info.drv
  /nix/store/fj22rcsjsmdxw976kvyswfa4m9appysk-initrd.drv
  /nix/store/bd1f976m6dj4a6xl2dd8wwwj8v2ik3am-nixos-system-peti-18.03pre130719.a66ce38acea.drv
building path(s) ‘/nix/store/qd8a3y9f42g6i1b64xxb54cl7ayz7r4p-passwd.pam’
building path(s) ‘/nix/store/im073c7f987v63k3i2dqic8mi93fwfw6-polkit-1.pam’
building path(s) ‘/nix/store/gyf9f8ialrbzpaddhzbmfb751p36vdc0-runuser-l.pam’
building path(s) ‘/nix/store/7q47a2agg99vdiqxp84hyccfb22nmacs-screen.pam’
building path(s) ‘/nix/store/yqiyv4k1mx1jisb2jfphdmahvvii5vmq-closure-info’
building path(s) ‘/nix/store/166711dv6ap17smmjl6balr63hq52d6f-slim.pam’
building path(s) ‘/nix/store/5wk44dqxfh2n76l3sr4p09l1r5syrix6-slimlock.pam’
building path(s) ‘/nix/store/0bi1jrf0cds5528pqqpcl835936pm8vw-sshd.pam’
/nix/store/aj9rz4k3xvg8q9fzqfnb0q123707zp0n-builder: line 1: .attrs.sh: No such file or directory
builder for ‘/nix/store/g7nwzjjm5hl127y8hh7mi2sv8f2wwjdb-closure-info.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/fj22rcsjsmdxw976kvyswfa4m9appysk-initrd.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/p8v06xfrb1bkxz2rdz4b2knnf9yvc0v3-su.pam’
building path(s) ‘/nix/store/k1vnby8dqbcp3g16h7lpiymyg8nsvjq7-sudo.pam’
building path(s) ‘/nix/store/yb7axprkj4k2c4xqj51dn1ynsfqawla9-system-path’
building path(s) ‘/nix/store/zi8g7vwqnhfqljfyg5z47fs36zf4gxwm-systemd-user.pam’
cannot build derivation ‘/nix/store/bd1f976m6dj4a6xl2dd8wwwj8v2ik3am-nixos-system-peti-18.03pre130719.a66ce38acea.drv’: 1 dependencies couldn't be built
[31;1merror:[0m build of ‘/nix/store/bd1f976m6dj4a6xl2dd8wwwj8v2ik3am-nixos-system-peti-18.03pre130719.a66ce38acea.drv’ failed
~~~

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36336
