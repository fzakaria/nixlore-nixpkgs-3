From: "roosemberth" <roosemberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] twitter-color-emoji: build with python3
Date: Tue, 29 Oct 2019 22:47:02 +0000
Message-ID: <72272.c547662876@nixpkgs.nixlore.dev>
In-Reply-To: <72272@nixpkgs.nixlore.dev>
References: <72272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72272#issuecomment-547662876
X-GitHub-Login: roosemberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build and visualize the font with gnome-font-viewer and running nixosTests.fontconfig-default-fonts succeeded.

 Test log
<pre>
/run/user/1000/tmp.zFTEKrHCby git clone https://github.com/worldofpeace/nixpkgs --recursive --depth 1 -b twitter-color-emoji/fix
Cloning into 'nixpkgs'...
remote: Enumerating objects: 32984, done.
remote: Counting objects: 100% (32984/32984), done.
remote: Compressing objects: 100% (22340/22340), done.
remote: Total 32984 (delta 777), reused 22152 (delta 483), pack-reused 0
Receiving objects: 100% (32984/32984), 21.58 MiB | 10.12 MiB/s, done.
Resolving deltas: 100% (777/777), done.
 INS  [dm] /run/user/1000/tmp.zFTEKrHCby ll                                                                                                                                                      8s
total 0
drwx------  3 roosemberth users  60 Oct 29 23:36 ./
drwx------ 24 roosemberth users 540 Oct 29 23:36 ../
drwxr-xr-x  9 roosemberth users 320 Oct 29 23:36 nixpkgs/
 INS  [dm] /run/user/1000/tmp.zFTEKrHCby export NIX_PATH=.
 CMD  [dm] /run/user/1000/tmp.zFTEKrHCby nix-build '<nixpkgs>' -A nixosTests.fontconfig-default-fonts
these derivations will be built:
  /nix/store/03ynzn07z0qpc4ri7mrkyvphjnxhcr7b-unit-systemd-backlight-.service.drv
  /nix/store/b8kkyxn1dpazwcg8j3208jznfn5snabv-pam-environment.drv
  /nix/store/07agik47pmhc4m1hch5ysv4jr7vj0n4y-polkit-1.pam.drv
  /nix/store/gzvfpqgcjgwb3i53s37llkz1svwqhbni-etc-journald.conf.drv
  /nix/store/09r37yka3r1x8j1x83kgzm0rncp5kyzd-unit-systemd-journald.service.drv
  /nix/store/0nwb5xcpxjk14bz8f1a0kxx8ara0qvsr-unit-systemd-nspawn-.service.drv
  /nix/store/s230qgzl868298laz717sgdvf587b906-unit-script-backdoor-start.drv
  /nix/store/18cjm33caqh7mjyldpy9ayqbna8v6xw6-unit-backdoor.service.drv
  /nix/store/1dd8h4d3b5dsbqawk48sax8yn7shasn7-systemd-user.pam.drv
  /nix/store/1fgdyqqb1l1a7xmh4hwafsmvdxbz6qmy-chpasswd.pam.drv
  /nix/store/218pby462givzidk65whihyj7cy23b3j-xscreensaver.pam.drv
  /nix/store/2ni4v1aq78hy17vrg0pw0i0qm567gv0s-firewall-start.drv
  /nix/store/2qvvz463rj29grgf4zknlqjfv6lzfpzv-audit-disable.drv
  /nix/store/2z6ncczybdbmnzswv4pl2v0ncd5im9n1-unit-post-resume.target.drv
  /nix/store/36m0aqlqm3ik7d7v5dnff4gli1cz1rpz-dhcpcd.exit-hook.drv
  /nix/store/386asfy0lkd77758z49q2dibrimcaqdi-set-environment.drv
  /nix/store/3jg7dbjrs7rjrrx16ydh5s4bb31fjw6v-unit-console-getty.service-disabled.drv
  /nix/store/3n35rhbmzr0w86x7cs553cz8jac7f6cq-unit-fs.target.drv
  /nix/store/3r4hwxg1afhrp6lchv31s8h2w379dr1g-nixos-enter.drv
  /nix/store/njmxbf13mk0zqx8h8q2mfphnnf6zpvxx-noto-fonts-emoji-unstable-2019-10-22.drv
  /nix/store/3w12gd4w756agayh2gh5ma8wy417br76-fonts.conf.drv
  /nix/store/3xg3x0hbzg2b60b515ppwk5l4hrn0pz5-client.conf.drv
  /nix/store/40rid4bpb27j5xn8ki09ng47is0yhy6m-etc-60-nixos.conf.drv
  /nix/store/41xsm5kgd38jg3dhn1z2338fll8bcjln-unit-serial-getty-.service.drv
  /nix/store/nkf0n676fg8scr0m01zznpxm0qy3wrg8-etc-hosts.drv
  /nix/store/r4fms1dyjgx1lrjj2yj634670fg0hpaw-etc-nsswitch.conf.drv
  /nix/store/xs1xi0js5am5ljb4aly2vs2dffqc46b2-etc-nscd.conf.drv
  /nix/store/42lxc5fdaf23pkzipyr13bk3hj78k8n8-unit-nscd.service.drv
  /nix/store/48xnqdvawfx01577l863wlmbw0avb2p3-unit-nix-optimise.service.drv
  /nix/store/4fcvag36dkblhj2pj5a79jr46p88l4py-unit-systemd-journal-flush.service.drv
  /nix/store/4fy3q6fa3scn55bl00g7g5nl79hjv5p9-etc-10-nixos.rules.drv
  /nix/store/7r63j4zji65w98z9kwzh14bscfli6izq-command-not-found.drv
  /nix/store/4hfc80zljyi1w07fqb3akk3fhpafpmk7-etc-bashrc.drv
  /nix/store/58x7dpdhhq5zqs1dh1q9zg0k7p9f9r68-fc-53-no-bitmaps.conf.drv
  /nix/store/5hj8mardrnss90mkjr6ndba28d5pqpsw-unit-systemd-random-seed.service.drv
  /nix/store/5hkg8fanf45q7qnr9l4b424cpplx53lw-issue.drv
  /nix/store/5ixjy4k5p33shnnap68anz62s5xj3wdx-nixos-rebuild.drv
  /nix/store/61qmrv9x53sxjiw1hf70ymmfxgbzy6kn-etc-ssh_known_hosts.drv
  /nix/store/66dgy038ad7lbmy9km6cq3i0hy0h9zxl-unit-systemd-binfmt.service.drv
  /nix/store/6a24kbla01dx6794jnb74ivdc3hridgv-nixos.conf.drv
  /nix/store/6jk460k6sxkibmn8nqxzcwsdphavp8jk-sudo.pam.drv
  /nix/store/6lwr8w4sjjgyp85il7x6pwdf8p2qqdbz-unit-systemd-remount-fs.service.drv
  /nix/store/6mksymf9nfrxrkn020g50qk0j3kh0jdj-ftp.pam.drv
  /nix/store/6nqvq10a5lxrklsq9p2z12knypzd0pvb-unit-script-network-link-eth1-start.drv
  /nix/store/6xayqh74a3dbl7cj228d2xcc9jg182k1-unit-script-nix-gc-start.drv
  /nix/store/72w1cs95w70wq7ji24ml2p1sqajkgc64-unit-systemd-journal-gatewayd.socket.drv
  /nix/store/73wqddhmsfhqaf8bggy69dxhag9cwdmw-groupmems.pam.drv
  /nix/store/7a7b5g60jchhfzrps8rr8bmy4jij5i3n-etc-nixos.conf.drv
  /nix/store/bpqjya4hn95a0wi623rsdraya8l5d4xi-ipv6-privacy-extensions.rules.drv
  /nix/store/c23g6jssl47a5kmkw8k94q5ljiranjb9-ipv6-privacy-extensions.rules.drv
  /nix/store/d4h1m56hqnhpbfacy1g6ih9i7ma5nl06-extra-udev-rules.drv
  /nix/store/wlrjrpc2x5lvpivm1829p09l8gch672l-extra-hwdb-file.drv
  /nix/store/7bl6jb1qnn6r2lp8mygcnm3hjzavrs6z-hwdb.bin.drv
  /nix/store/7d5q0cg4rnlav1fixf7kfs41ikj16rc8-etc-sleep.conf.drv
  /nix/store/7f3b8nb9hscckrc7bdxrcycv0hanmy0s-install-grub.pl.drv
  /nix/store/7hvdvvms8ywafvksap271ah4ndhgvdfa-etc-coredump.conf.drv
  /nix/store/7j6igj95sr1k8snvcanqpz92y35gl1nv-etc-os-release.drv
  /nix/store/7jylk69d1jgpchxnhr7ihy8hb8ypds26-etc-fstab.drv
  /nix/store/826blk1x3qpw9f2i5gi674rdnsgvv2bg-unit-local-fs.target.drv
  /nix/store/8i07kgbxjyfk1ngww4z14a22h4xyv6c8-etc-resolvconf.conf.drv
  /nix/store/94hsa2y0fx6rlhxifxh3gs2lfjz1gk5f-nixos-version.drv
  /nix/store/cxgyx427l65mbakgi17dcjkfillcvwdx-nixos-install.drv
  /nix/store/f69qnyg5cv3l1x02j2qb7gw8cigz5p6s-nixos-generate-config.drv
  /nix/store/md83ri3fjjh7s888zi3mmjfmskh5hmpx-nixos-container.drv
  /nix/store/sxyc2zz7bsrbl771v7qmv2nvyif13w29-nixos-option.drv
  /nix/store/zbgd5fm1957f4xi198sqygspbl188amb-nixos-build-vms.drv
  /nix/store/wxl4dpfz5rrkz1j3bkyl4z5yqqd8xbqc-system-path.drv
  /nix/store/8k7ry9ipjswfwmgl6wqvpi246bd7gf29-unit-polkit.service.drv
  /nix/store/9dmc5r4mag0s6d59msdgml8lk68wrawz-runuser.pam.drv
  /nix/store/a6ccpsyzhs8rkd6l2rmp16q4y8zgbv9j-etc-subuid.drv
  /nix/store/aqyf0ymvxg4s6iss7b65hs6h9w99dwzx-etc-fuse.conf.drv
  /nix/store/arz3vcf69dx22h3l3f56qfdj0akp5zvl-i3lock.pam.drv
  /nix/store/b885jx16vnc5zzzbcpnq5px6ij5d9cr5-xlock.pam.drv
  /nix/store/c65xxyskm4am78cgrk01qk2qga1c8z75-usermod.pam.drv
  /nix/store/c8hqdjpl2vxams66ddyr2jgkvwqh4c8r-chfn.pam.drv
  /nix/store/cafgzwrjqwhga2p37b7wagiymrp2xjyv-etc-hostname.drv
  /nix/store/d4m1s9fabvavfryg3p9j9cx0gpc2d1ys-kbd-env.drv
  /nix/store/dnwxkgaai8nxjjyzp1466amj6ikj8zpi-etc-system.conf.drv
  /nix/store/dzbaaw4jdz1vqlldmlq411qj8b3xaplv-i3lock-color.pam.drv
  /nix/store/fh2k3rsn38qvjzzn474iyb54bza2qgjr-groupmod.pam.drv
  /nix/store/r2r1bw508hn4i54ll5kb953ymqp0lzrl-dbus-catalog.xml.drv
  /nix/store/jcc1qbsm4pwjajhv8zx4rm3i71377041-dbus-1.drv
  /nix/store/rjhayvcjk3zvhrfm1s7jn0zsngppgf06-unit-dbus.service.drv
  /nix/store/xb93gl5gpnw3289rf4z3kxhr5kh3pk51-unit-graphical-session.target.drv
  /nix/store/xvn65nhci0cczj199yvy2p44pd6155mq-unit-dbus.socket.drv
  /nix/store/k7wg8wbd58iidnw6xvk3gz931x2zdaxn-unit-script-nixos-activation-start.drv
  /nix/store/znhqh4nidb2zssabxfp4705lyyr625q2-unit-nixos-activation.service.drv
  /nix/store/ghnfdfrfyyzm6s6rz52jq2qv6p61pyf7-user-units.drv
  /nix/store/giv2dav2hrl2dhgsrgw1bkiyc9l75680-screen.pam.drv
  /nix/store/grjdgvy7l9pabh30f5zx4q6w2wvipxaq-smb-dummy.conf.drv
  /nix/store/gxzrskq77l89af10w2qj6c99hisdgzrq-login.pam.drv
  /nix/store/h4czbqspkj84dx43zmj19dpx1kh7wrdf-cups.pam.drv
  /nix/store/bbdx5sspwq9k7akp22zq0053i6xfj5y1-firmware.drv
  /nix/store/i2x6ysk8w5jmjapcaxwm44kq4vn726d5-etc-nixos.conf.drv
  /nix/store/ijancdd5rsj4accwbmwq9mb1ykrc7qx6-other.pam.drv
  /nix/store/ix7w5l6pi5z9hdsj96s7amm6cryxvkw5-groupdel.pam.drv
  /nix/store/ks19j41q3qzyb2yc5901n0xpkrnmis10-etc-profile.drv
  /nix/store/l5dcc8x56q38krdl65r7jk7zlh8q1mml-locale.conf.drv
  /nix/store/lavpspl78j6vlkbfggcqvb50m0ihbkij-etc-nanorc.drv
  /nix/store/lgr149qg7grhh1gc7381rpq0cnpxkm9b-useradd.pam.drv
  /nix/store/lqflv0qz19mzv45msav2dcigf1ji2vj7-runuser-l.pam.drv
  /nix/store/mjvn7iihfzgwr1yffyxzah21rbr6ikkf-useradd.drv
  /nix/store/n7n0gbkl318qrnzga4f70bgick5cc2q0-chsh.pam.drv
  /nix/store/nh8pv0l3wvbbkyhxj8489a6wq2i4975h-etc-ssh_config.drv
  /nix/store/p4s614ic8dsx3incn9v2jf59vvnjad64-login.defs.drv
  /nix/store/pbmsx4xfri0dfk4jlira11k361b5s1cm-vconsole.conf.drv
  /nix/store/q770agw86yl80fiazfsnz20ml3x1vxb6-etc-subgid.drv
  /nix/store/qbfk1jf76zb03drjxay6xscpqldwsmhj-passwd.pam.drv
  /nix/store/aadhq1a4pccppkgqkxjng6g1ifwfhq1w-fc-cache.drv
  /nix/store/ifz7677j9p9jq57xddngjmfg66gg4pa1-fc-00-nixos-cache.conf.drv
  /nix/store/ik7a6wawfc5rgp3rk3n4ffc7ap2fm45r-fc-10-nixos-rendering.conf.drv
  /nix/store/r3wp6wwinikw7dwh7xbnl6364im2jq3c-fc-52-nixos-default-fonts.conf.drv
  /nix/store/9h5k64myprn9aj4i9dfi0baa3hard9ih-fc-cache.drv
  /nix/store/vn7mvbi0q11dg49fhhs6f84j9i16ba2m-fc-00-nixos-cache.conf.drv
  /nix/store/wvcrwkxsg66rfb409mfs7cjrfskxkvra-fc-53-nixos-reject-type1.conf.drv
  /nix/store/kxqz9jq29aj6navzhhrjihvpq6jbywhl-fontconfig-conf.drv
  /nix/store/qik8msvql0c6bp9zmzn4xp8ggrgyp9bl-fontconfig-etc.drv
  /nix/store/9l9ibwqb5p8ilp6gn86nzwdwb5id6wsy-unit-systemd-udevd.service.drv
  /nix/store/l93p4nzm5360xnmp3xs7b9a0wzxzvx7n-audit-stop.drv
  /nix/store/a6l0ipv0qw2kgv0aj0h2bi2f64jdl91s-unit-audit.service.drv
  /nix/store/n9mf8jbazwxrzwq12z2mxjc3v8y7fqc0-unit-script-network-local-commands-start.drv
  /nix/store/aywfx6vmy9hcxik5085s9y1fk6pysb14-unit-network-local-commands.service.drv
  /nix/store/bpizrxf9qnwyka0ymrf8x6h9kzi7gsw4-unit-systemd-vconsole-setup.service.drv
  /nix/store/ckn5ma0qwp6wgxs7jiyklhjxrwq6am4d-unit-network-interfaces.target.drv
  /nix/store/fqgb9iqd7bmgap3033il7gdxhhwv2j97-unit-script-prepare-kexec-start.drv
  /nix/store/d64wr7yqanc2914rky8yv7l92n5s1rd3-unit-prepare-kexec.service.drv
  /nix/store/addfk7zjynf8xbsb63dww9i5bcyckz3w-firewall-stop.drv
  /nix/store/y6qz4hnbswzzvxbmrdy3w6ywwry3a6mq-firewall-reload.drv
  /nix/store/di91h67fhfdia6h0zh4gblxqvkhj6kj7-unit-firewall.service.drv
  /nix/store/hhm4v21z0gjralr6xj79289hrxikysb9-unit-systemd-logind.service.drv
  /nix/store/idf60hnhsip305fd5m5ivxxwxdk5yly5-unit-network-link-eth1.service.drv
  /nix/store/9b4c5dqh3rylr9wc2d7iq2nc8sjrj3jk-unit-script-container_-pre-stop.drv
  /nix/store/9bxi1p65b28h3yypp555xa704733qbj0-reload-container.drv
  /nix/store/f9n9dbzh7fwmr9znms6l4r7f9d6ayqif-unit-script-container_-pre-start.drv
  /nix/store/iri7y4aakww3d5gaw4sr7c45hndvzf7g-unit-script-container_-post-start.drv
  /nix/store/lccd2kiql7d1b2ay9pa84466v8wbhpgw-container-init.drv
  /nix/store/p3c3fsp39qv2x5aljz44n2pamrrdakyh-unit-script-container_-start.drv
  /nix/store/jj2fnhphyqvsrsj1vmrk5y4z0y31n07j-unit-container-.service.drv
  /nix/store/jnq3c4vms5jf8bnpgv2z1jhcndabj6qq-unit-nix-daemon.service.drv
  /nix/store/jqzyyr3lxqc0q83f0hdhb9rdwzdif94l-unit-systemd-user-sessions.service.drv
  /nix/store/k95xzkb8giy5hbhs574v140a5g7c2zvz-unit-nix-gc.service.drv
  /nix/store/kcjxsa9k0j4f3m9a5ncss3czdvplyqn6-unit-resolvconf.service.drv
  /nix/store/kjkfr50yr23rzli7izlls2hj3cs93ka8-unit-systemd-udev-settle.service.drv
  /nix/store/kkv65rdd0pm8icyzb2i86vir9czcby49-unit-remote-fs.target.drv
  /nix/store/as5m3vvdlm6mmm04pa4qn2ha21dxi2n7-dhcpcd.conf.drv
  /nix/store/lfl3c8yafs7y6yfmzwi1xvkfqnk35zsq-unit-dhcpcd.service.drv
  /nix/store/n3qs75kmfbqp4rsg8v9xbbwlm5nf6x7h-unit-dbus.service.drv
  /nix/store/n7k4h6s27sy2qwaj256z4czi08ixhaib-unit-network-online.target.drv
  /nix/store/nds6gx068aas1py88401b7mzmh6bywi0-unit-systemd-fsck-.service.drv
  /nix/store/niv4q7hlyf1rxmil4ca20l9p2ibdncih-unit-user-.service.drv
  /nix/store/nppv2w5xmia8cy00viq71893aq796v8y-unit-qemu-guest-agent.service.drv
  /nix/store/nrpqvavr37bwrz54jzgmabrx4xj4and1-unit-systemd-timedated.service.drv
  /nix/store/sj5c8haq9n1ga9kl24ffyv0dbsrjxr5f-unit-script-post-resume-start.drv
  /nix/store/nvqs277jny2c65jvc42fx0ab9sk0myh9-unit-post-resume.service.drv
  /nix/store/p15kgb3qqd7blqxfn183ddd2wy43h3p3-unit-getty-.service.drv
  /nix/store/pg200ihjrll50ldiwgayi9y3kiiwzr1g-unit-script-network-setup-start.drv
  /nix/store/p960xc0j5r9dbcn9i0hdwlzds6brszqr-unit-network-setup.service.drv
  /nix/store/pzqlyjfizp96qirbibg9jlhdqgbigi7b-unit-serial-getty-ttyS0.service-disabled.drv
  /nix/store/rcr6mxbvj79vk3n2m9z7lva82c0ml21k-unit-container-getty-.service.drv
  /nix/store/s3yl6lc37jnnygn397az56d8v86b8v48-unit-systemd-update-utmp.service.drv
  /nix/store/sbyq1cyfgrxzzfv5rf6s84l9b4grj3md-unit-systemd-modules-load.service.drv
  /nix/store/spra450w4aq6jwz7ngln47s8g751mbl6-unit-keys.target.drv
  /nix/store/i4jj885hddxjfbhgd8bm5p3mvi86pbdn-unit-script-pre-sleep-start.drv
  /nix/store/v99plrj6i9yx8fl5w7sfgwyalissbs1d-unit-pre-sleep.service.drv
  /nix/store/x6x7dgp6n3fjwlq5i093s42fmpfz8q11-unit-user-runtime-dir-.service.drv
  /nix/store/9rdgk458y357rgmymkz41bg8cfsbhg2m-unit-script-network-addresses-eth1-pre-stop.drv
  /nix/store/kcdh0yxk255xh7z8cziwz5k6dq5cr4rw-unit-script-network-addresses-eth1-start.drv
  /nix/store/xapabikj034r2r9f24991fsnijiks206-unit-network-addresses-eth1.service.drv
  /nix/store/yd8q2ac3xw57ca8z7hr1ybwgqfgyjmva-unit-systemd-sysctl.service.drv
  /nix/store/yf0l0h1v270j86zz1hqh386mdcxzj593-unit-save-hwclock.service.drv
  /nix/store/yl4b2imb1x83wmapipdqy2ja4hjgiglm-unit-serial-getty-hvc0.service-disabled.drv
  /nix/store/zdk04yyix214cyl4qiifvrcrnydkx99r-unit-nix-daemon.socket.drv
  /nix/store/zzvlp3sq6cy5pz364jr8w2rc9l5cn6l6-unit-multi-user.target.drv
  /nix/store/qv9rnsqrjir4ddn0l9wwh4w61lqpxzrj-system-units.drv
  /nix/store/r48v2v4czysdrw47mbm87i6wfwjjfxyl-etc-shells.drv
  /nix/store/s71laaz77jpglmdp5b73bqksj72y8bni-vlock.pam.drv
  /nix/store/scmpf338ikjykysw1d52c55cvaci0dk4-etc-logind.conf.drv
  /nix/store/sfzmic87nb0bprnfnf2cvqqjvlbdd2qx-groupadd.pam.drv
  /nix/store/wpd4qlasfg1s26z9986czniiw88y97bz-etc-user.conf.drv
  /nix/store/x9xbfkgmdvpg5q9bd25raksvxv64pbfw-su.pam.drv
  /nix/store/yg4phrmixb3qdgch10drlk0g81iz1b9z-userdel.pam.drv
  /nix/store/yyss72ldcbmf3gk06m89lzxi8g203csq-etc-host.conf.drv
  /nix/store/k7s05vjslam3w5h9n4w2db618hqn1l0h-udev-path.drv
  /nix/store/z881175bximl59hmlxwy4wmzl9dg0rzl-udev-rules.drv
  /nix/store/8knj16sjh5a7a1brdd3273rwwbn50j5h-etc.drv
  /nix/store/mynsfd3xgcr9g0jd7gmydsph9nvasl1m-local-cmds.drv
  /nix/store/py8cjjsyyxi90sxfw73cx7gka3i1g22x-mounts.sh.drv
  /nix/store/9nn5ig6h4v6fzf26yf7xj1rwxp9q3rjj-stage-2-init.sh.drv
  /nix/store/aaz2fkar4qznprm2mr4mbnwswxf6xr4m-append-initrd-secrets.drv
  /nix/store/p7xgzgq4g31af58hnlajmgs3q4bh7ail-grub-config.xml.drv
  /nix/store/fzhz25dvyclba7xzryf7gmmfzjyv62sb-install-grub.sh.drv
  /nix/store/kr6vnbzq9dssg9cw0ln48wzrl91lvs4s-kernel-modules.drv
  /nix/store/zndpmb6m9ji7ga2w5jq1wzcxqvb49vwh-users-groups.json.drv
  /nix/store/vxmx92dlnzzn86h89km4d4z050ds025f-nixos-system-machine-20.03.git.06590af.drv
  /nix/store/asshh5mgh1kzyhp14f396az2fsl71zsq-closure-info.drv
  /nix/store/jf8by6nran4m1cj0bl239zzcvw5c8mfv-run-nixos-vm.drv
  /nix/store/x7zlahn9hcb046f75bz8vlss2fggrzwh-nixos-vm.drv
  /nix/store/l37w9jp33hjr5ksxhz3cm6ch1b98y2w1-nixos-test-driver-fontconfig-default-fonts.drv
  /nix/store/nfrpz5a080hfsbjck5mcfk98w38gngb2-vm-test-run-fontconfig-default-fonts.drv
these paths will be fetched (258.35 MiB download, 1096.29 MiB unpacked):
  /nix/store/06mrdpb1fldv9v60sgshhn1d1x7w2zbc-texinfo-interactive-6.5
  /nix/store/0946r7l6galxvxg929zk3wdhlbgx6v8n-nghttp2-1.39.2-lib
  /nix/store/09cvrjckb34m9z2ayhhgxwqibp9mny03-perl5.30.0-Term-ReadLine-Gnu-1.36
  /nix/store/0djwwc36p0q1xf5qbdd59kpza0s7v00q-dejavu-fonts-2.37
  /nix/store/0fswam0vpyxgzi4qzinbxs3zi5qvsnp2-perl5.30.0-File-Listing-6.04
  /nix/store/0hipfm5dgbiv40kycz18vwwwmmgvi7ns-libsndfile-1.0.28
  /nix/store/0hzmrh4sps7pmjbanjfgh7sfr8li0m4h-coreutils-8.31
  /nix/store/0immm9c7f6ysixxa5q0rrj5xsl2aykin-gdk-pixbuf-2.40.0-dev
  /nix/store/0jdyhnaz6vlaw9m4z0sfq4pihlj6b1g7-openssh-8.1p1
  /nix/store/0n483mrm41py4c605f8r8d4yr24wsc0v-coreutils-8.31-info
  /nix/store/0s441jrkdxg9wd0vc5v3p34sb92vbv2x-gnused-4.7-info
  /nix/store/0sh5b0jf27znkpy9wrzna3yyq4yd78x7-openresolv-3.9.2
  /nix/store/0v742zjgnys6bzxjwnsndhyklashrvns-qemu-host-cpu-only-for-vm-tests-4.1.0
  /nix/store/0xswia4b391bnhnwsjcbcqax2iv10q7r-fontconfig-2.10.2-dev
  /nix/store/1arbyzwmxasvm66n003i86jpcbakaxdh-tzdata-2019b
  /nix/store/1kcri49lfsc9q8v9msvcj3d5d9pymcpc-libunwind-1.3.1
  /nix/store/1lkj38sxk26i3h71amr52v50jv7j494s-kmod-blacklist-22-1.1ubuntu1
  /nix/store/1n9kpr7b58z93bs6j1wyz167fb4x4lmh-man-db-2.8.6.1
  /nix/store/1nngjam9xqly2cxrkglx5q0pxk4pm5m6-curl-7.66.0
  /nix/store/22mjpc4lh69mfs4l5m7157fbsffc5w3r-libxslt-1.1.33-dev
  /nix/store/249j3wqr8yyghsa19dvflbwdf1b2gb0r-lvm2-2.03.01
  /nix/store/27v5y8qy40kq5yhg2ki690c290avnp07-onig-6.9.3
  /nix/store/2ckc3hc270rw37565ljdjim1i2mzndjc-libpulseaudio-13.0
  /nix/store/2fpz80mr7jzyfyz32fviad8f6xs5b7ym-man-db-2.8.6.1-doc
  /nix/store/2i40iqgnbvm79wmry7jh1ja1rmfafkn4-jquery-1.11.3
  /nix/store/2y0hw3f8qprvwwwzi4ywkiv7pga5s4pm-texinfo-6.5
  /nix/store/30fgpf56rsr1w0g0xxs8aiyyfqp5vcym-lzo-2.10
  /nix/store/30rs4y05pns2d6c5qjz0h9gnb29ps8zm-libtool-2.4.6-lib
  /nix/store/363yv11gapzj2fr8sdmf76bi15rwpz5m-tremor-unstable-2018-03-16
  /nix/store/39jcw0864x0hlvnm445rz3g3bpmgkmy5-perl5.30.0-XML-Parser-2.46
  /nix/store/3abpygfwrqym973s2cw3ggmmx56spd01-fuse-2.9.9
  /nix/store/3c3bpfsydsm3kqm2m0ga467zknvvb9gg-fuse-3.7.0
  /nix/store/3cnff2yjwnb8y4m0myhf6gknbqlax70r-alsa-lib-1.1.9
  /nix/store/3fqjph32mwaygl97r6yd9v5xf8w0pwhj-libogg-1.3.4
  /nix/store/3m4psg743fdcqgmq7761r6adny4akmxz-btrfs-progs-5.2.2
  /nix/store/3pcsjl86r32in8wnx6nwqwvjn259fx9z-audit-2.8.5-bin
  /nix/store/3vylp9i6pgawr93lvfzmadq7gs50b7yq-bind-9.14.7-man
  /nix/store/3w8drmbdypyhbybpmbh8wyb5mdbzabzk-perl5.30.0-WWW-RobotRules-6.02
  /nix/store/443w7wj2hw9zcm3wyjwfs6lqgqk1v8q7-hook
  /nix/store/44cdfdz4n33iq6r03cvkzfa8jahf4436-diffutils-3.7-info
  /nix/store/44fc2qd8fwvxcqzrpzhd092wyid8svmi-udisks-2.8.4-man
  /nix/store/44wqlivkviaqsyb6lwanaj0wrldpvqah-libcap-2.27-doc
  /nix/store/45zm4qlg1xw487jnihm25rrlvrpj4xa8-aws-sdk-cpp-1.7.90
  /nix/store/48m0m8hvlw492kiq99rplmr7h81lfd4n-font-bh-lucidatypewriter-75dpi-1.0.3
  /nix/store/49k1k00a2k4g3vxz94pa6xfwlg45qg20-perl5.30.0-HTTP-Negotiate-6.01
  /nix/store/4iywjmbsgj5mvj8i4bvmgcrwx40pkfmw-perl5.30.0-Try-Tiny-0.30
  /nix/store/4m2hi2fwjlw3y13aimkq55ww2bgbzyqk-audiofile-0.3.6
  /nix/store/4pvrnqdyhbkc352snqbsxhlfs1dxwyp5-attr-2.4.48-man
  /nix/store/4qzqhf57b2f1z19jikj83r1f29b297za-perl5.30.0-URI-1.76
  /nix/store/4raxvk6vj57q9h5z4zzvq9ildayvrp1n-kmod-26
  /nix/store/4sj74j6051yik1m09p56p0izrb5y0sr5-libmnl-1.0.4
  /nix/store/4w6nchq693z21668179ipzxl6frvzq87-nix.conf
  /nix/store/4ygy5zh80yd41xz17k509gn7qlssxmz4-font-misc-misc-1.1.2
  /nix/store/50rwilclzb8pf2zb9s10nk9vazan6vd5-security-wrapper
  /nix/store/52321v94apchp4l1r1d7w8sb9pvl81k0-libsodium-1.0.18
  /nix/store/533glc42qd10g34ww47f9acsk6nqhw94-imagemagick-6.9.10-68-doc
  /nix/store/5a5zpak5v1fgi3n2s09wx7p1r5jf6bdg-optipng-0.7.7
  /nix/store/5amrgskbi7s9ab4r5s4r3770x33f5vpq-libpipeline-1.5.1
  /nix/store/5asxc8jan69vhp06yy3sysr7ic9f6r7q-less-551
  /nix/store/5b0j5kaaka4rz0mqbx039likhcdlpnvc-udisks-2.8.4
  /nix/store/5ba51qb1ws2j91p01bwz42q7191mxirp-jquery-ui-1.11.4
  /nix/store/5gk0q3z3w3qlx43f4dzs0bckhwhc4czc-libXScrnSaver-1.2.3
  /nix/store/5x465ngiw3zz9gjmjncr8vxfrmhdmka3-libnfnetlink-1.0.1
  /nix/store/5yvxg0s7g7dfr8p6swwi8rn4byrsa7lf-dbus-1.12.16
  /nix/store/6a4wh7ayg2br71pxrwgz51596cg1jjf7-perl5.30.0-Test-RequiresInternet-0.05
  /nix/store/6f86skf8l2wyima77d71mlbisan9rvlx-libassuan-2.5.3
  /nix/store/6gncmafdf64cnkrc4wxzb6gh149yls1i-initrd-linux-4.19.81
  /nix/store/6h845xm9h719sm33yqfki3ajf3197j54-kexec-tools-2.0.20
  /nix/store/6ix48xnffxby44sf3k7rlhwmj6bvv6vz-atk-2.34.1
  /nix/store/6jnl6d7p5mj4d75zg1sd0mdyivnh7mms-perl5.30.0-XML-LibXML-2.0134
  /nix/store/6ms8dh0bmlhnsgy9x68x8wm07y1rhgh3-audit-2.8.5
  /nix/store/6mza8p8ygz0j028bw00f5l01976cppzd-fftw-double-3.3.8
  /nix/store/6n4g3a8m2g0abplaf3b348k35a10maxd-sudoers
  /nix/store/6qmn3n33ibw91xlhqczxvqcwzv8c5a06-libtheora-1.1.1
  /nix/store/6vylr517yyd5zd1f76njg627lavl3g2z-qemu-4.1.0-ga
  /nix/store/6y9z1b3gvbknywyxw6b70laiar6hdpkw-libblockdev-2.23
  /nix/store/713z2dlgbi0nspi5hyl6hbf0m2kr7li3-icu4c-64.2
  /nix/store/71w2hyc8f38jliqim2xi7dsr2i4623j5-perl-5.30.0-man
  /nix/store/71xq6s13ci31rnn140whf6xnsq883vnd-libheif-1.5.1
  /nix/store/75sh26nragvq2nzv46isv2wdmj56pp7x-thin-provisioning-tools-0.7.6
  /nix/store/75yb2lv3mz6qhghr9wx8jn6z16j130kh-net-tools-1.60_p20170221182432
  /nix/store/75zaq662pkjxi2ywvfpda56m069b2plm-librsvg-2.46.1
  /nix/store/77ajga2pkkmvvyls6ww3x6amkwp2jf96-x265-3.2
  /nix/store/799ig51i99f6qirc4cndmk28rdaaa163-epoxy-1.5.3
  /nix/store/7bbgnhrw9b06zhjh724wn0pydwff6d0f-ntfs3g-2017.3.23
  /nix/store/7cwvb6g1kyic5bxpij1l8g2d3f3lx1vy-iptables-1.8.3
  /nix/store/7lxxvd1csv3v19ly8z6f8ycmk80wc8xi-xauth-1.1
  /nix/store/7n73wfdqngws4zq3mcdm6fkdpw9ql6rq-attr-2.4.48-bin
  /nix/store/7rxxdlvpmmhymynjgvv0qblwyfw8wp2s-bind-9.14.7-host
  /nix/store/7s0773dji80kvn8ysb8xwjywwgl7f0mz-findutils-4.7.0-info
  /nix/store/7spzz505c92dzifa37izapr3yd9vhyaa-ilmbase-2.3.0
  /nix/store/7z7496pxm1bsj0ikyvq38vbxq7gfzzpk-cryptsetup-2.1.0
  /nix/store/84m35vdvfqb3dw3qn91nijpw91bljwyi-shadow-4.7-man
  /nix/store/86mw576mal51la0f0kxb937ad6hjxfn4-bind-9.14.7-lib
  /nix/store/86qzzjc4fjx4pgx4ghbip8dqr2aqnqj8-perl5.30.0-JSON-4.02
  /nix/store/8c1cin8midhxjdzwhsqa6ya8iwknf0az-f2fs-tools-1.13.0
  /nix/store/8fnn3a4ac31n95vzgxivprxrn867czd7-util-linux-2.33.2
  /nix/store/8ka35qzc7z2msm3filnn5mzx4nk3b8h3-sudo-1.8.28
  /nix/store/8nr7xy8bg1qn468sl9yrrhr7kwh67xfb-shared-mime-info-1.13.1
  /nix/store/8qq2iibsvv6l5cg71h7bkz5pc393lfq5-nix-2.3.1-man
  /nix/store/8xvp4vxz1fnj8qpfsw3zp34z6yzschiq-attr-2.4.48-doc
  /nix/store/8ylf9rpv8b511f6dhqcb232rbm93l9ym-perl5.30.0-XML-NamespaceSupport-1.12
  /nix/store/9fmjxmc7xdwhiky8zbvxyxd7yyg20h0h-at-spi2-atk-2.34.0
  /nix/store/9fzi2d6rfgbrz8w422v54dv8jw1k45r6-pango-1.43.0
  /nix/store/9g8pj492pfk4rx3namp98sgch342pkml-volume_key-0.3.11
  /nix/store/9hikq1r04w5r5rzjbl4hf3xdg0z3phrk-zfs-user-0.8.2-lib
  /nix/store/9j4q0m4z39bxwjwazk6dy8hwgfnspj73-bash-interactive-4.4-p23-info
  /nix/store/9m518qfv3lmnwkr86wd2xxvcrqqcfvlc-gptfdisk-1.0.4
  /nix/store/9s7bfmg2ayv0sr41praspjjrzhvl1mdq-djvulibre-3.5.27-bin
  /nix/store/9v2iq51q4hnczxj5r98gxszdi1b1h2x8-lndir-1.0.3
  /nix/store/a0immx04ncbm8q2ik9qikzl72i62h4kj-nix-2.3.1
  /nix/store/a4a4pw1lijw73wgi62q7962b77qgdsyy-usbredir-0.8.0
  /nix/store/a6jdq1g4ly7s2rwxyiywmkccdq92i4v4-gtk+3-3.24.12
  /nix/store/agd13w8a2876hiqddxyh0y5d82iza80a-time-1.9
  /nix/store/agd6rdgrfjj93sjrwl6x5a7kg5ayzn16-bash-completion-2.9
  /nix/store/agna0sdb751ra1r0474dsj82b191f6rm-harfbuzz-2.6.2
  /nix/store/aivg2mgazfghsw2zdwxfv2zkj2zrrq15-xz-5.2.4-doc
  /nix/store/ajk5ghygwcj4m21i0gw0krhhp6ws069l-gst-plugins-base-1.16.0
  /nix/store/am3n216qbkaqhbq4an8873bwk3cnjnb7-openexr-2.3.0-bin
  /nix/store/ayb4w94qfh68a6yqwn0hwhiv2y72ari2-fftw-double-3.3.8-dev
  /nix/store/azvikdphacbll0rfh27dn1mbv69070jj-libseccomp-2.4.1-lib
  /nix/store/b14258c3bbhvln5gaj43i480f3rm7sb2-openjpeg-2.3.1-dev
  /nix/store/b3213gvkyxiw51dly057lcivrv01rkdx-libXmu-1.1.3
  /nix/store/b5vav4gryl0344fqcyza3bbv08p696xq-neo-2476
  /nix/store/blp1v9dr78xzvzypsd0mfn5vdp6ivgq6-elfutils-0.176
  /nix/store/bnbwrj91ks1qpzsr9qfirphx5j1w9sxv-fftw-single-3.3.8
  /nix/store/br11vd0qim96k5rahlfadspj7slj920b-libgudev-233
  /nix/store/br78gn55cfr806cf42a3qlxwaxdh137v-gnugrep-3.3-info
  /nix/store/bs163qjvawymxc3hbb2f9svlfjdy50mb-dmraid-1.0.0.rc16
  /nix/store/byksrfrqv01iimaqv6k817ipyj4zvlmn-fontconfig-2.10.2
  /nix/store/c1mlkjkkgr5mv7c8gpllf50bgxa43rpr-openldap-2.4.48
  /nix/store/c2g9axzdqs54vcl3y8al3a6h32gy9v1q-nix-bash-completions-0.6.7
  /nix/store/c4g9sv35k04lsyynhsn5c5ii8cnm2azh-e2fsprogs-1.45.4-info
  /nix/store/c5amhpl6zc2vrbrnc9ibavm7miysjgny-perl5.30.0-Test-Fatal-0.014
  /nix/store/c6758qqsczz6gy54n2g4f70g11fj4k98-systemd-243
  /nix/store/ca950pmfnsxnxv9qxpfrznxjanpkjl1w-glibc-locales-2.27
  /nix/store/ccs2i4nmza7bb90w7hi4455vq2ybgp0h-e2fsprogs-1.45.4
  /nix/store/cd7r7nf6gskfh6xhbnwdcr8xn68va471-font-cursor-misc-1.0.3
  /nix/store/cnai382fcpw65fjik3ws6ibcl7h8i6al-perl5.30.0-HTTP-Daemon-6.01
  /nix/store/cpcwv84brzalyff2j6wr6f8s57mcbvj5-editline-1.16.1
  /nix/store/crscs7zndgn64kin4s4mknsf6ya46mp2-gnupg-2.2.17
  /nix/store/cv09r84a01672sdmzgy3iybw24w9y66z-SDL2-2.0.10
  /nix/store/cvi86azwmhl8pdmfb2jvcg0rlbr16byr-brotli-1.0.7-lib
  /nix/store/d1ygyqn1jx6xzjvwg9dm79ra9hd9v8ib-nss-3.46.1
  /nix/store/d2fqsxfy85cp039g62svj7ygfyx6lvkd-perl5.30.0-DBI-1.642
  /nix/store/d8vzjqkm1a9qi5c8kql0gzlha8r1lx2h-dosfstools-4.1
  /nix/store/diknx56kcbs9c05jnh5kafbaw3pglr4w-libaio-0.3.110
  /nix/store/dj67l0g5sv2cfacry7rfvvn23qg5jima-source
  /nix/store/dl9inrkdhjjjqg2n51kb509dbix727b0-pcsclite-1.8.25-bin
  /nix/store/dmfghk7s36lm40rd0wdjahi08lx2agnx-libressl-3.0.2
  /nix/store/f8si2chqdcpmq879my62d535fyfsm6is-mpfr-4.0.2
  /nix/store/fcdxbbbi5ajhkwsq65cmn71da8rrc66s-perl5.30.0-Encode-Locale-1.05
  /nix/store/fg8zc24v2im9bys5fqgs90vg8vp0709d-libapparmor-2.13.3
  /nix/store/fhkpn9z2gmxb0dsxzqba4p6vii4ndj61-rsync-3.1.3
  /nix/store/fl4hwpcv3a8p5nnnjxk724iaiway520b-gawk-5.0.1-man
  /nix/store/fm49126fqz81n60a6xrxapplk6sx79rd-perl5.30.0-HTTP-Message-6.18
  /nix/store/fs1qa2ig5dw4cigw9swyaslrcg3bamsm-dbus-1.12.16-doc
  /nix/store/fy912xi7w8ibvzz2dc2aiwqrr6cm7h5v-polkit-0.116
  /nix/store/fz9giy7ia702ka2n3302710rzn6fmwvj-libpng-1.2.59
  /nix/store/g3dly679zav4kx6msdk9db0sfd5n2i98-nano-4.5-info
  /nix/store/g3hhxmivcrjf3pkryngvn72s3grj3sy8-libvorbis-1.3.6
  /nix/store/g3p4qz0f5yjfjmrmh2fmf7zc3f033rn2-libpcap-1.9.1
  /nix/store/g3qxxbrqna99xvk5bhfzrd1lfrv94dfc-xfsprogs-4.19.0
  /nix/store/g9ig8ib446w2xa79sxx050fjlklxbr61-vde2-2.3.2
  /nix/store/g9lshzzsbnkqrfp1nks26v44m8ing8dc-boehm-gc-8.0.4
  /nix/store/gbrqp80hkl7ra9r61bv2pbnfwakrj2wr-e2fsprogs-1.45.4-man
  /nix/store/gfw7w8wm7b8zg7h2rlj51a2fbcb00bhw-flac-1.3.3
  /nix/store/ggfxn5csw99fd7dbmlpl7knrcwy0ggxh-bash-interactive-4.4-p23-man
  /nix/store/gm218mzh6ipym1zlkrss9b1a2hxk3vns-netpbm-10.82.01
  /nix/store/gmw0y4whb91x2lf3ljq6wy5d824vgbn0-bzip2-1.0.6.0.1-man
  /nix/store/h421j7bnl2mdvfhvm5qrafbhfbs3nix9-libressl-3.0.2-man
  /nix/store/h66lyld5h3cwqzqgs0hnp09fgkkzkgk1-acl-2.2.53-man
  /nix/store/hhgv15fm6z3jypn2cgyycl9di8aci5nz-librsvg-2.46.1-dev
  /nix/store/hl1d1c6fjdac9sw7baqic7sfbh1zlkr2-linux-pam-1.3.1-man
  /nix/store/hmciqhdx87rfap01gnzl8q3hyhn36lqj-system-shutdown
  /nix/store/hp72jgssi71fvrhg5cch8ipxv3ar41f1-gdk-pixbuf-2.40.0
  /nix/store/hpj1rym5q517imfll3djq4d18idi94kk-libXft-2.3.3
  /nix/store/i3mqx82f9l1ixaj6sni8y0x7c3mcmqwa-exfat-1.3.0
  /nix/store/i6mbp2169vs4b66r6zbr73nmfrsns9r9-perl5.30.0-libwww-perl-6.39
  /nix/store/i7fb9a7mabivw9x7j3ykcr8361rkhqyj-libressl-3.0.2-nc
  /nix/store/ibapc87n1ixsp9k4cqwf0jgh0z96yfkp-openexr-2.3.0
  /nix/store/ibg9afayc804sxsl9q5szajj73p6l0x7-libndctl-66-lib
  /nix/store/ivpizah4jjs28im5hzspdfx6a5hnjrw8-shadow-4.7
  /nix/store/j9bh50zpsq1wcizvk7cf9dyj8519nrdj-gnutar-1.32-info
  /nix/store/jaybzbav9bd8fjxm9ln1w4s7z2vnadlg-virglrenderer-0.7.0
  /nix/store/jcdqy0dvigjidqqm6gav9ddzfpmyidn9-openexr-2.3.0-dev
  /nix/store/jchx31zj2mlx2iaam55r3pn463j7kcqm-perl5.30.0-HTTP-Cookies-6.04
  /nix/store/jg4i3z6n670xd8j76xkd4hgd8dabkqbn-dhcpcd-8.1.1
  /nix/store/jglypw3mzkidlw70lhdz0a0b4w897vz6-util-linux-2.33.2-bin
  /nix/store/jvi2sdc0p6rblmnxp59za8ib5xjd71in-libedit-20191025-3.1
  /nix/store/k1xn3x8n00jh92gwpivr6jb1jm7xfgp6-nspr-4.22
  /nix/store/k3d3lmlz83mv5py555195dqax0v4mrzw-system-sendmail-1.0
  /nix/store/k7b163mw3qvzndqbfwi70c7v2l27v6wm-shadow-4.7-su
  /nix/store/kkpn00dd6vmzljgv6nxsy4wl5f72yz6l-perl5.30.0-HTML-Parser-3.72
  /nix/store/kq0cb8q0b873xy8raf63h7iyx8v4jlgg-perl5.30.0-XML-Writer-0.625
  /nix/store/kz48zlqlqwa2irqi6yfx154ammfczppz-perl5.30.0-DBD-SQLite-1.64
  /nix/store/l1yh97pxhwkr43vabi3qyvazb63y3fnx-nixos-test-driver
  /nix/store/l889x5kw1s3ny546njb6qkblx8kznl3j-libyaml-0.2.2
  /nix/store/l8q251ir0r51yadpy8zbkgxrjkc81d1k-libXt-1.2.0-dev
  /nix/store/l9alprymxk89flx13q1hlhbjsi979k1x-gawk-5.0.1-info
  /nix/store/lgdd1ngzir4cgsnf0xnnw3hc777jn4jd-openssl-1.0.2t
  /nix/store/lgm9ji9akbf3ig9rdxajfjcw1qal69ng-perl5.30.0-HTML-Tagset-3.20
  /nix/store/lh4789ap3azkrhbr9cfssjjlfv2gbisi-libnftnl-1.1.4
  /nix/store/lhzlkpkayzymbj2886s6x28ims9as18q-font-bh-100dpi-1.0.3
  /nix/store/lkmbiidhjgj1h55vil7s5warkwm73838-linux-pam-1.3.1-doc
  /nix/store/lm3p1vs9h35y9qsfr2n7z2hy5gdkvaav-dconf-0.34.0-lib
  /nix/store/lmig11l84r2hhbq9n7rnv10ixldsmv7l-lvm2-2.03.01
  /nix/store/lp8zkbdsv1wlas0cmiq3vk10wkl8634p-perl5.30.0-XML-Twig-3.52
  /nix/store/lqzm8bclwp39d6yxd8bd3rjmjzcp7a6q-lcms2-2.9-dev
  /nix/store/m17gd7crryv2l7j1i35gxsb2bqv1xgih-libcap-2.27-man
  /nix/store/m4f4va4rwrvh7am2gjg0nqaymwvkkdim-libnetfilter_conntrack-1.0.7
  /nix/store/mip3qrmd1fxyhrkmqn43ilv6867ga47f-gzip-1.10-info
  /nix/store/mk43isgqgigyngj1c11p2y1cvkbfdpnb-util-linux-2.33.2-man
  /nix/store/ml4i11dziqc5v2p4pagyd51rjxigd5pr-gzip-1.10-man
  /nix/store/mm4qppj05j0zm820mf7qdvxbmjd77qx4-perl5.30.0-File-Slurp-9999.28
  /nix/store/mnvsb1q2xxlgvhgk7zlvr3bgkxl1c15l-libcap-2.27
  /nix/store/mw7mvymc9iqc892vqj8r7qs8sjl9pshm-npth-1.6
  /nix/store/n0gy8p37pla1jvbsywhv44n7aj3nd70p-nilfs-utils-2.2.7
  /nix/store/n3nnjq2bzz9snxcp33n6vyr0ivyrx1zm-readline-7.0p5
  /nix/store/n3xwl9z5iw795d912kh6xs08yq15qrxq-popt-1.16
  /nix/store/n95zvxzxjg83yhpw4w193hl2jfyx3xgd-fontconfig-2.10.2-bin
  /nix/store/nblq8bdjb3syy2bnd99nv0ynygqh7wvn-djvulibre-3.5.27
  /nix/store/ndglyyaxivsshwkd9231wydpm2dc72mj-xfsprogs-4.19.0-bin
  /nix/store/nkia6kkhspsphfjpqwz4y29vw0d0vagb-imagemagick-6.9.10-68
  /nix/store/nlsq0y0ha1m1mqna6fp2c2fqj0nh3w34-nfs-utils-2.4.1
  /nix/store/nyj2wikypmjk958gkpih2wq6f7k0rhph-systemd-243-man
  /nix/store/nzbv23d0h80sv10wqy1dla9jjsjlj4fp-djvulibre-3.5.27-dev
  /nix/store/p19q7h2mc4h4aam3sjxcgqh3ypi8w41y-perl5.30.0-String-ShellQuote-1.04
  /nix/store/p7j4iawsip5dfjys2fwfdrankjnlyrns-perl5.30.0-IO-HTML-1.001
  /nix/store/p9myj76z2zw5n2w64r9c66kzrdnicpbd-cdparanoia-III-10.2
  /nix/store/pdq03ny8ykl15b6qmmmmjvm90x7gkm6m-libcacard-2.7.0
  /nix/store/pjyyhy1k7irjcpfjfibscr4wk377w9hh-spice-0.14.2
  /nix/store/pmcag8y2y0jw65wcyjx7b2p9p12kbri3-gentium-5.000
  /nix/store/pmd2fyy8yj73ab2p8gpcdhvdm5wrkn1a-liberation-fonts-2.00.4
  /nix/store/ps4n7yh05c4rvyma33fnvj89hwi0yqa5-curl-7.66.0-man
  /nix/store/psawijcy36rzjh51xqi50cvrqwhjh6c7-cpio-2.12
  /nix/store/psgdpgyxzrz5kzg7ni3xlv70linw32yx-json-c-0.13.1
  /nix/store/pvjgld89k9pd4lzh1lklim97964rxaz2-getconf-1003.1-2008
  /nix/store/pvskcwvpah347hrx4z4z616szwd9cdqz-acl-2.2.53-bin
  /nix/store/qb98pdkw4b52d3wl5lv2amfxcpiy2p5b-pcsclite-1.8.25
  /nix/store/qdiz0r9qapqk5kq4f46vaa1xi7mhlwa3-ilmbase-2.3.0-dev
  /nix/store/qh09pk3wrid45ywza5xrv7h6hbb4zxg0-imagemagick-6.9.10-68-dev
  /nix/store/qizn3a2fxry1ad38spb362hbjglii7bz-libatasmart-0.19
  /nix/store/qk9bd6jbhi1ph718gw99cbjx10sg3hb8-getent-1003.1-2008
  /nix/store/qpa25xsx8ijcbya1l7xv49bhhi9nwgbp-ca-certificates.crt
  /nix/store/qv3bfj5s3b9gvj3ipa5m55sh7s4ywjwa-libbytesize-2.1
  /nix/store/qxj8vq4ixjmi9ac5y4wf644ympr7haz8-perl5.30.0-Net-DBus-1.1.0
  /nix/store/r200anpikvsdaw658rkc5bgw8gsv3zpc-libidn2-2.2.0
  /nix/store/r26dvxmyfi8g9z83v6a2gpxwa8va64cf-jq-1.6-lib
  /nix/store/r5p6spcqd8snwhn2xq2z8sxhxr4w0zik-simple-dark-gray-bootloader-2018-08-28
  /nix/store/r6ifs51l96pb4dfdp4z2brhjm7935nc3-e2fsprogs-1.45.4-bin
  /nix/store/r8r0axcx1z01npg4mk55wi6wh0b76ks3-perl5.30.0-HTTP-Date-6.02
  /nix/store/rfj5959jdvr9bwm4rfx3c91a6y4xvwqg-groff-1.22.4
  /nix/store/rgjxkvk2yb54r17q0smbdc3mrcmqxlsd-jq-1.6-bin
  /nix/store/rj7dxlrqv236l1avwlgsw2ax59fiwi4f-nix-info
  /nix/store/rs0qljxvns508xzfn8yzpmmfd0xqm7m1-perl5.30.0-XML-SAX-Base-1.09
  /nix/store/rw758a6haq1nspdxcjxz3j9s7wsfsvzd-kmod-debian-aliases-22-1.1.conf
  /nix/store/rwz821shh9hddw7di47wrg98s46cclka-nano-4.5
  /nix/store/s4hwvvsyq4f5qhk39yibsmjs8a08sjcd-perl5.30.0-LWP-MediaTypes-6.04
  /nix/store/sc9j7ngxn37klhpa30pawikyb1az6xkv-bash-interactive-4.4-p23
  /nix/store/sd1w2qsyyi8wh9zvlh2cbyasa6kii2hx-numactl-2.0.13
  /nix/store/sdm9j5himxgdcc4fhc5ccnnnwsh8z91a-aws-c-common-0.3.11
  /nix/store/sfm63mhdd0w690ikbk9dfshi80rg22mn-kbd-2.0.4
  /nix/store/sg311m9k3zi87rragsavswcnkjjl2z4i-perl5.30.0-Test-Needs-0.002006
  /nix/store/sm1zy0iab8l8368mlia824fzw1vf4iar-libde265-1.0.3
  /nix/store/szw9vr3599d0michhpj68nzs7drscfw4-xwininfo-1.1.4
  /nix/store/v63z0nhj53z1wr71siqd94w02hny2n6m-bcache-tools-1.0.7
  /nix/store/v91dl8cbrvk1v8camwx2qvab0mjmsni1-nix-2.3.1-doc
  /nix/store/v97fgd63bc3srbw0587rnymcayba5crn-zstd-1.4.3
  /nix/store/va3ij54zkqbdp599bvg1j6f1cszk2ppz-cyrus-sasl-2.1.27
  /nix/store/vbkyapmh7dwcqpy74ysjswa6n24kha4x-util-linux-2.33.2-bin
  /nix/store/vcf36cyvq2rb3ycain13vc6skh677xyn-libcap-ng-0.7.9
  /nix/store/vf7l2sya3v3qm1n5rf6v76d5jfq15k7r-lcms2-2.9-bin
  /nix/store/vfj47mf56wb7pnizdkidx5k88csn75x0-libopus-1.3.1
  /nix/store/vjzgq2c7h48r08inba2rjd561a5vgn1d-libksba-1.3.5
  /nix/store/w3daly7873ipn01zhmcv57xbbvdg9f9m-curl-7.66.0-bin
  /nix/store/w3jxic614hn0wgdn315lmh9zlmk8ww7l-font-bh-lucidatypewriter-100dpi-1.0.3
  /nix/store/w8gd6a8d293wimh8pav9gvb9m3bwihfb-libvisual-0.4.0
  /nix/store/wbrnf0vq7i13ppk83sdv1nn1rwvj4ybz-perl5.30.0-XML-SAX-1.02
  /nix/store/wg0mdf9s4s68x07dsh9078rvxvl2bd2h-procps-3.3.15
  /nix/store/wgh866cr43gz8qq4gsdrmszknjkzilpf-desktop-file-utils-0.24
  /nix/store/wl0zzikkz8g1z4n3q5fp5cwbkc1pl4kw-libssh2-1.9.0
  /nix/store/wrfzngk8sh1y7iay5xgfm18gpmhimwc3-polkit-0.116-bin
  /nix/store/wxwf2xlrk9zppjpxc4d0ib534yj9cpjy-grub-2.04
  /nix/store/wyzqd8ymwwy4sqrqb4x8y14ac4bz29kd-strace-5.3
  /nix/store/x2wm5hqsyr61q9wmaya86lnrmr20wjjn-gstreamer-1.16.0
  /nix/store/xclhhlajs3ylzp40hlyrchk6z4vjvc38-spidermonkey-60.9.0
  /nix/store/xj3ncf72380wp7cnbqhb55zyk78dd016-gpgme-1.13.1
  /nix/store/xmlfxrwf3aymvdx5rdgkmdmwwvk32n9d-speexdsp-1.2.0
  /nix/store/xnwjhslfr5032ai117z8pq5zync3g2xw-libtirpc-1.1.4
  /nix/store/xrd48ibzr71v5lvy3frwlc9v97rwv26v-vte-0.58.2
  /nix/store/xsljfrhp7hq2zz9zrbqvqn637b583ydf-orc-0.4.29
  /nix/store/xsp9mgz12n1fxb40q23zg83f3mngvs55-system-generators
  /nix/store/xypwli0w8arx0nlpil4bbhglqrjymlwx-libcroco-0.6.13
  /nix/store/y2qpc7v05l378hqqfhjyyx75s6yzjms6-fontconfig-2.10.2-lib
  /nix/store/y4rwhzxhv3p4wpm5vqjjvxaaj35pwfh1-acl-2.2.53-doc
  /nix/store/y60c2b308wgynd5w23x9js7mnpk56h6v-nss-cacert-3.46.1
  /nix/store/ydc84pvawm6s520q7pj1p3q7lg19k0bq-mdadm-4.1
  /nix/store/ydwbaqhixzdbzi27ksxl9zyszan8pccd-perl5.30.0-List-Compare-0.53
  /nix/store/yf1j5gq5fcln1igj5crv8v0jamcc3cf0-openssl-1.1.1d
  /nix/store/yh7hhjlbzn9wjxam22ff2wi9i0kbnk1a-perl5.30.0-Net-HTTP-6.19
  /nix/store/yl0pxdild12ncyhbbc8phsqi3qcx5ny7-iputils-20190709
  /nix/store/yrdbghz8f49id8y07ldw5x4dclmrmz4x-busybox-1.30.1-x86_64-unknown-linux-musl
  /nix/store/yxm4lw7q6x9zz7clhghgc53pmxjr8xrz-parted-3.2
  /nix/store/yxmmdlgb22bv13nfx13xqgi4w5ph1zl0-openjpeg-2.3.1
  /nix/store/z123d1ad9gj86g3fipzzpl4isjcnczq9-libmicrohttpd-0.9.67
  /nix/store/z28gsd8q0sgbcz5pz58fsx1jw9f5rbpy-pcre2-10.33
  /nix/store/z3vq8fwgqpbs7vzr16mgw36l41f1wg4n-at-spi2-core-2.34.0
  /nix/store/z4cirjdjngwq49hgf8d6qzqcjdz4sv3k-xz-5.2.4-man
  /nix/store/z8qmarj1nfi4kikdhz5w0l9382j9qmwl-libkrb5-1.17
  /nix/store/zafiw09vxg3877jxjxpqhp5dhc5ichp3-iproute2-5.3.0
  /nix/store/zgb6avgaqqw29zcidh3fa0mk6czvjyyy-linux-4.19.81
  /nix/store/zh39s9z2bbanxs9fdhp01d7irxp1m4wh-ncurses-6.1-20190112-man
  /nix/store/zirxl6y0l26d1gwrj0bwxkd32p9d8xmx-dvp-1.2.1
  /nix/store/zmrqjzwb6x73z5w4jabars9wskax5fbk-bash-interactive-4.4-p23-doc
  /nix/store/zq1gzaqm9j3fn2nlq6zndpyhljr5s42s-perl5.30.0-IO-Tty-1.12
  /nix/store/zqmqrc4q7h2f3mkavsjmprqkd125l0j6-nfs-utils-2.4.1-lib
  /nix/store/zv1ljlgdx314x0pbmydmrps1b6gy0knd-gsettings-desktop-schemas-3.34.0
  /nix/store/zyk9fgwmk1p61jnzg4a5v7sdgd02p98g-snappy-1.1.7
copying path '/nix/store/2i40iqgnbvm79wmry7jh1ja1rmfafkn4-jquery-1.11.3' from 'https://cache.nixos.org'...
copying path '/nix/store/pvskcwvpah347hrx4z4z616szwd9cdqz-acl-2.2.53-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/y4rwhzxhv3p4wpm5vqjjvxaaj35pwfh1-acl-2.2.53-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/h66lyld5h3cwqzqgs0hnp09fgkkzkgk1-acl-2.2.53-man' from 'https://cache.nixos.org'...
copying path '/nix/store/3cnff2yjwnb8y4m0myhf6gknbqlax70r-alsa-lib-1.1.9' from 'https://cache.nixos.org'...
copying path '/nix/store/6ix48xnffxby44sf3k7rlhwmj6bvv6vz-atk-2.34.1' from 'https://cache.nixos.org'...
copying path '/nix/store/7n73wfdqngws4zq3mcdm6fkdpw9ql6rq-attr-2.4.48-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/8xvp4vxz1fnj8qpfsw3zp34z6yzschiq-attr-2.4.48-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/4pvrnqdyhbkc352snqbsxhlfs1dxwyp5-attr-2.4.48-man' from 'https://cache.nixos.org'...
copying path '/nix/store/4m2hi2fwjlw3y13aimkq55ww2bgbzyqk-audiofile-0.3.6' from 'https://cache.nixos.org'...
copying path '/nix/store/6ms8dh0bmlhnsgy9x68x8wm07y1rhgh3-audit-2.8.5' from 'https://cache.nixos.org'...
copying path '/nix/store/sdm9j5himxgdcc4fhc5ccnnnwsh8z91a-aws-c-common-0.3.11' from 'https://cache.nixos.org'...
copying path '/nix/store/3pcsjl86r32in8wnx6nwqwvjn259fx9z-audit-2.8.5-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/agd6rdgrfjj93sjrwl6x5a7kg5ayzn16-bash-completion-2.9' from 'https://cache.nixos.org'...
copying path '/nix/store/86mw576mal51la0f0kxb937ad6hjxfn4-bind-9.14.7-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/3vylp9i6pgawr93lvfzmadq7gs50b7yq-bind-9.14.7-man' from 'https://cache.nixos.org'...
copying path '/nix/store/7rxxdlvpmmhymynjgvv0qblwyfw8wp2s-bind-9.14.7-host' from 'https://cache.nixos.org'...
copying path '/nix/store/g9lshzzsbnkqrfp1nks26v44m8ing8dc-boehm-gc-8.0.4' from 'https://cache.nixos.org'...
copying path '/nix/store/cvi86azwmhl8pdmfb2jvcg0rlbr16byr-brotli-1.0.7-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/yrdbghz8f49id8y07ldw5x4dclmrmz4x-busybox-1.30.1-x86_64-unknown-linux-musl' from 'https://cache.nixos.org'...
copying path '/nix/store/gmw0y4whb91x2lf3ljq6wy5d824vgbn0-bzip2-1.0.6.0.1-man' from 'https://cache.nixos.org'...
copying path '/nix/store/qpa25xsx8ijcbya1l7xv49bhhi9nwgbp-ca-certificates.crt' from 'https://cache.nixos.org'...
copying path '/nix/store/p9myj76z2zw5n2w64r9c66kzrdnicpbd-cdparanoia-III-10.2' from 'https://cache.nixos.org'...
copying path '/nix/store/0n483mrm41py4c605f8r8d4yr24wsc0v-coreutils-8.31-info' from 'https://cache.nixos.org'...
copying path '/nix/store/psawijcy36rzjh51xqi50cvrqwhjh6c7-cpio-2.12' from 'https://cache.nixos.org'...
copying path '/nix/store/ps4n7yh05c4rvyma33fnvj89hwi0yqa5-curl-7.66.0-man' from 'https://cache.nixos.org'...
copying path '/nix/store/lm3p1vs9h35y9qsfr2n7z2hy5gdkvaav-dconf-0.34.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/0djwwc36p0q1xf5qbdd59kpza0s7v00q-dejavu-fonts-2.37' from 'https://cache.nixos.org'...
copying path '/nix/store/wgh866cr43gz8qq4gsdrmszknjkzilpf-desktop-file-utils-0.24' from 'https://cache.nixos.org'...
copying path '/nix/store/jg4i3z6n670xd8j76xkd4hgd8dabkqbn-dhcpcd-8.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/44cdfdz4n33iq6r03cvkzfa8jahf4436-diffutils-3.7-info' from 'https://cache.nixos.org'...
copying path '/nix/store/nblq8bdjb3syy2bnd99nv0ynygqh7wvn-djvulibre-3.5.27' from 'https://cache.nixos.org'...
copying path '/nix/store/d8vzjqkm1a9qi5c8kql0gzlha8r1lx2h-dosfstools-4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/9s7bfmg2ayv0sr41praspjjrzhvl1mdq-djvulibre-3.5.27-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/zirxl6y0l26d1gwrj0bwxkd32p9d8xmx-dvp-1.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/nzbv23d0h80sv10wqy1dla9jjsjlj4fp-djvulibre-3.5.27-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ccs2i4nmza7bb90w7hi4455vq2ybgp0h-e2fsprogs-1.45.4' from 'https://cache.nixos.org'...
copying path '/nix/store/cpcwv84brzalyff2j6wr6f8s57mcbvj5-editline-1.16.1' from 'https://cache.nixos.org'...
copying path '/nix/store/r6ifs51l96pb4dfdp4z2brhjm7935nc3-e2fsprogs-1.45.4-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/799ig51i99f6qirc4cndmk28rdaaa163-epoxy-1.5.3' from 'https://cache.nixos.org'...
copying path '/nix/store/c4g9sv35k04lsyynhsn5c5ii8cnm2azh-e2fsprogs-1.45.4-info' from 'https://cache.nixos.org'...
copying path '/nix/store/gbrqp80hkl7ra9r61bv2pbnfwakrj2wr-e2fsprogs-1.45.4-man' from 'https://cache.nixos.org'...
copying path '/nix/store/8c1cin8midhxjdzwhsqa6ya8iwknf0az-f2fs-tools-1.13.0' from 'https://cache.nixos.org'...
copying path '/nix/store/6mza8p8ygz0j028bw00f5l01976cppzd-fftw-double-3.3.8' from 'https://cache.nixos.org'...
copying path '/nix/store/bnbwrj91ks1qpzsr9qfirphx5j1w9sxv-fftw-single-3.3.8' from 'https://cache.nixos.org'...
copying path '/nix/store/ayb4w94qfh68a6yqwn0hwhiv2y72ari2-fftw-double-3.3.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7s0773dji80kvn8ysb8xwjywwgl7f0mz-findutils-4.7.0-info' from 'https://cache.nixos.org'...
copying path '/nix/store/lhzlkpkayzymbj2886s6x28ims9as18q-font-bh-100dpi-1.0.3' from 'https://cache.nixos.org'...
copying path '/nix/store/w3jxic614hn0wgdn315lmh9zlmk8ww7l-font-bh-lucidatypewriter-100dpi-1.0.3' from 'https://cache.nixos.org'...
copying path '/nix/store/48m0m8hvlw492kiq99rplmr7h81lfd4n-font-bh-lucidatypewriter-75dpi-1.0.3' from 'https://cache.nixos.org'...
copying path '/nix/store/cd7r7nf6gskfh6xhbnwdcr8xn68va471-font-cursor-misc-1.0.3' from 'https://cache.nixos.org'...
copying path '/nix/store/4ygy5zh80yd41xz17k509gn7qlssxmz4-font-misc-misc-1.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/byksrfrqv01iimaqv6k817ipyj4zvlmn-fontconfig-2.10.2' from 'https://cache.nixos.org'...
copying path '/nix/store/l9alprymxk89flx13q1hlhbjsi979k1x-gawk-5.0.1-info' from 'https://cache.nixos.org'...
copying path '/nix/store/y2qpc7v05l378hqqfhjyyx75s6yzjms6-fontconfig-2.10.2-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/fl4hwpcv3a8p5nnnjxk724iaiway520b-gawk-5.0.1-man' from 'https://cache.nixos.org'...
copying path '/nix/store/n95zvxzxjg83yhpw4w193hl2jfyx3xgd-fontconfig-2.10.2-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/hp72jgssi71fvrhg5cch8ipxv3ar41f1-gdk-pixbuf-2.40.0' from 'https://cache.nixos.org'...
copying path '/nix/store/0xswia4b391bnhnwsjcbcqax2iv10q7r-fontconfig-2.10.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/0immm9c7f6ysixxa5q0rrj5xsl2aykin-gdk-pixbuf-2.40.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/pmcag8y2y0jw65wcyjx7b2p9p12kbri3-gentium-5.000' from 'https://cache.nixos.org'...
copying path '/nix/store/pvjgld89k9pd4lzh1lklim97964rxaz2-getconf-1003.1-2008' from 'https://cache.nixos.org'...
copying path '/nix/store/qk9bd6jbhi1ph718gw99cbjx10sg3hb8-getent-1003.1-2008' from 'https://cache.nixos.org'...
copying path '/nix/store/ca950pmfnsxnxv9qxpfrznxjanpkjl1w-glibc-locales-2.27' from 'https://cache.nixos.org'...
copying path '/nix/store/br78gn55cfr806cf42a3qlxwaxdh137v-gnugrep-3.3-info' from 'https://cache.nixos.org'...
copying path '/nix/store/0s441jrkdxg9wd0vc5v3p34sb92vbv2x-gnused-4.7-info' from 'https://cache.nixos.org'...
copying path '/nix/store/j9bh50zpsq1wcizvk7cf9dyj8519nrdj-gnutar-1.32-info' from 'https://cache.nixos.org'...
copying path '/nix/store/rfj5959jdvr9bwm4rfx3c91a6y4xvwqg-groff-1.22.4' from 'https://cache.nixos.org'...
copying path '/nix/store/zv1ljlgdx314x0pbmydmrps1b6gy0knd-gsettings-desktop-schemas-3.34.0' from 'https://cache.nixos.org'...
copying path '/nix/store/mip3qrmd1fxyhrkmqn43ilv6867ga47f-gzip-1.10-info' from 'https://cache.nixos.org'...
copying path '/nix/store/z3vq8fwgqpbs7vzr16mgw36l41f1wg4n-at-spi2-core-2.34.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ml4i11dziqc5v2p4pagyd51rjxigd5pr-gzip-1.10-man' from 'https://cache.nixos.org'...
copying path '/nix/store/9fmjxmc7xdwhiky8zbvxyxd7yyg20h0h-at-spi2-atk-2.34.0' from 'https://cache.nixos.org'...
copying path '/nix/store/agna0sdb751ra1r0474dsj82b191f6rm-harfbuzz-2.6.2' from 'https://cache.nixos.org'...
copying path '/nix/store/443w7wj2hw9zcm3wyjwfs6lqgqk1v8q7-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/713z2dlgbi0nspi5hyl6hbf0m2kr7li3-icu4c-64.2' from 'https://cache.nixos.org'...
copying path '/nix/store/blp1v9dr78xzvzypsd0mfn5vdp6ivgq6-elfutils-0.176' from 'https://cache.nixos.org'...
copying path '/nix/store/7spzz505c92dzifa37izapr3yd9vhyaa-ilmbase-2.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/533glc42qd10g34ww47f9acsk6nqhw94-imagemagick-6.9.10-68-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/qdiz0r9qapqk5kq4f46vaa1xi7mhlwa3-ilmbase-2.3.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/6gncmafdf64cnkrc4wxzb6gh149yls1i-initrd-linux-4.19.81' from 'https://cache.nixos.org'...
copying path '/nix/store/5ba51qb1ws2j91p01bwz42q7191mxirp-jquery-ui-1.11.4' from 'https://cache.nixos.org'...
copying path '/nix/store/psgdpgyxzrz5kzg7ni3xlv70linw32yx-json-c-0.13.1' from 'https://cache.nixos.org'...
copying path '/nix/store/sfm63mhdd0w690ikbk9dfshi80rg22mn-kbd-2.0.4' from 'https://cache.nixos.org'...
copying path '/nix/store/6h845xm9h719sm33yqfki3ajf3197j54-kexec-tools-2.0.20' from 'https://cache.nixos.org'...
copying path '/nix/store/4raxvk6vj57q9h5z4zzvq9ildayvrp1n-kmod-26' from 'https://cache.nixos.org'...
copying path '/nix/store/1lkj38sxk26i3h71amr52v50jv7j494s-kmod-blacklist-22-1.1ubuntu1' from 'https://cache.nixos.org'...
copying path '/nix/store/rw758a6haq1nspdxcjxz3j9s7wsfsvzd-kmod-debian-aliases-22-1.1.conf' from 'https://cache.nixos.org'...
copying path '/nix/store/vf7l2sya3v3qm1n5rf6v76d5jfq15k7r-lcms2-2.9-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/5asxc8jan69vhp06yy3sysr7ic9f6r7q-less-551' from 'https://cache.nixos.org'...
copying path '/nix/store/lqzm8bclwp39d6yxd8bd3rjmjzcp7a6q-lcms2-2.9-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/5gk0q3z3w3qlx43f4dzs0bckhwhc4czc-libXScrnSaver-1.2.3' from 'https://cache.nixos.org'...
copying path '/nix/store/hpj1rym5q517imfll3djq4d18idi94kk-libXft-2.3.3' from 'https://cache.nixos.org'...
copying path '/nix/store/b3213gvkyxiw51dly057lcivrv01rkdx-libXmu-1.1.3' from 'https://cache.nixos.org'...
copying path '/nix/store/l8q251ir0r51yadpy8zbkgxrjkc81d1k-libXt-1.2.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/diknx56kcbs9c05jnh5kafbaw3pglr4w-libaio-0.3.110' from 'https://cache.nixos.org'...
copying path '/nix/store/fg8zc24v2im9bys5fqgs90vg8vp0709d-libapparmor-2.13.3' from 'https://cache.nixos.org'...
copying path '/nix/store/6f86skf8l2wyima77d71mlbisan9rvlx-libassuan-2.5.3' from 'https://cache.nixos.org'...
copying path '/nix/store/qizn3a2fxry1ad38spb362hbjglii7bz-libatasmart-0.19' from 'https://cache.nixos.org'...
copying path '/nix/store/mnvsb1q2xxlgvhgk7zlvr3bgkxl1c15l-libcap-2.27' from 'https://cache.nixos.org'...
copying path '/nix/store/vcf36cyvq2rb3ycain13vc6skh677xyn-libcap-ng-0.7.9' from 'https://cache.nixos.org'...
copying path '/nix/store/44wqlivkviaqsyb6lwanaj0wrldpvqah-libcap-2.27-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/m17gd7crryv2l7j1i35gxsb2bqv1xgih-libcap-2.27-man' from 'https://cache.nixos.org'...
copying path '/nix/store/xypwli0w8arx0nlpil4bbhglqrjymlwx-libcroco-0.6.13' from 'https://cache.nixos.org'...
copying path '/nix/store/sm1zy0iab8l8368mlia824fzw1vf4iar-libde265-1.0.3' from 'https://cache.nixos.org'...
copying path '/nix/store/jvi2sdc0p6rblmnxp59za8ib5xjd71in-libedit-20191025-3.1' from 'https://cache.nixos.org'...
copying path '/nix/store/pmd2fyy8yj73ab2p8gpcdhvdm5wrkn1a-liberation-fonts-2.00.4' from 'https://cache.nixos.org'...
copying path '/nix/store/br11vd0qim96k5rahlfadspj7slj920b-libgudev-233' from 'https://cache.nixos.org'...
copying path '/nix/store/r200anpikvsdaw658rkc5bgw8gsv3zpc-libidn2-2.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/z8qmarj1nfi4kikdhz5w0l9382j9qmwl-libkrb5-1.17' from 'https://cache.nixos.org'...
copying path '/nix/store/yl0pxdild12ncyhbbc8phsqi3qcx5ny7-iputils-20190709' from 'https://cache.nixos.org'...
copying path '/nix/store/va3ij54zkqbdp599bvg1j6f1cszk2ppz-cyrus-sasl-2.1.27' from 'https://cache.nixos.org'...
copying path '/nix/store/vjzgq2c7h48r08inba2rjd561a5vgn1d-libksba-1.3.5' from 'https://cache.nixos.org'...
copying path '/nix/store/z123d1ad9gj86g3fipzzpl4isjcnczq9-libmicrohttpd-0.9.67' from 'https://cache.nixos.org'...
copying path '/nix/store/4sj74j6051yik1m09p56p0izrb5y0sr5-libmnl-1.0.4' from 'https://cache.nixos.org'...
copying path '/nix/store/5x465ngiw3zz9gjmjncr8vxfrmhdmka3-libnfnetlink-1.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/lh4789ap3azkrhbr9cfssjjlfv2gbisi-libnftnl-1.1.4' from 'https://cache.nixos.org'...
copying path '/nix/store/m4f4va4rwrvh7am2gjg0nqaymwvkkdim-libnetfilter_conntrack-1.0.7' from 'https://cache.nixos.org'...
copying path '/nix/store/3fqjph32mwaygl97r6yd9v5xf8w0pwhj-libogg-1.3.4' from 'https://cache.nixos.org'...
copying path '/nix/store/vfj47mf56wb7pnizdkidx5k88csn75x0-libopus-1.3.1' from 'https://cache.nixos.org'...
copying path '/nix/store/gfw7w8wm7b8zg7h2rlj51a2fbcb00bhw-flac-1.3.3' from 'https://cache.nixos.org'...
copying path '/nix/store/g3p4qz0f5yjfjmrmh2fmf7zc3f033rn2-libpcap-1.9.1' from 'https://cache.nixos.org'...
copying path '/nix/store/5amrgskbi7s9ab4r5s4r3770x33f5vpq-libpipeline-1.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/7cwvb6g1kyic5bxpij1l8g2d3f3lx1vy-iptables-1.8.3' from 'https://cache.nixos.org'...
copying path '/nix/store/fz9giy7ia702ka2n3302710rzn6fmwvj-libpng-1.2.59' from 'https://cache.nixos.org'...
copying path '/nix/store/zafiw09vxg3877jxjxpqhp5dhc5ichp3-iproute2-5.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/h421j7bnl2mdvfhvm5qrafbhfbs3nix9-libressl-3.0.2-man' from 'https://cache.nixos.org'...
copying path '/nix/store/azvikdphacbll0rfh27dn1mbv69070jj-libseccomp-2.4.1-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/52321v94apchp4l1r1d7w8sb9pvl81k0-libsodium-1.0.18' from 'https://cache.nixos.org'...
copying path '/nix/store/wl0zzikkz8g1z4n3q5fp5cwbkc1pl4kw-libssh2-1.9.0' from 'https://cache.nixos.org'...
copying path '/nix/store/6qmn3n33ibw91xlhqczxvqcwzv8c5a06-libtheora-1.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/xnwjhslfr5032ai117z8pq5zync3g2xw-libtirpc-1.1.4' from 'https://cache.nixos.org'...
copying path '/nix/store/30rs4y05pns2d6c5qjz0h9gnb29ps8zm-libtool-2.4.6-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/1kcri49lfsc9q8v9msvcj3d5d9pymcpc-libunwind-1.3.1' from 'https://cache.nixos.org'...
copying path '/nix/store/w8gd6a8d293wimh8pav9gvb9m3bwihfb-libvisual-0.4.0' from 'https://cache.nixos.org'...
copying path '/nix/store/x2wm5hqsyr61q9wmaya86lnrmr20wjjn-gstreamer-1.16.0' from 'https://cache.nixos.org'...
copying path '/nix/store/g3hhxmivcrjf3pkryngvn72s3grj3sy8-libvorbis-1.3.6' from 'https://cache.nixos.org'...
copying path '/nix/store/22mjpc4lh69mfs4l5m7157fbsffc5w3r-libxslt-1.1.33-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/0hipfm5dgbiv40kycz18vwwwmmgvi7ns-libsndfile-1.0.28' from 'https://cache.nixos.org'...
copying path '/nix/store/l889x5kw1s3ny546njb6qkblx8kznl3j-libyaml-0.2.2' from 'https://cache.nixos.org'...
copying path '/nix/store/zgb6avgaqqw29zcidh3fa0mk6czvjyyy-linux-4.19.81' from 'https://cache.nixos.org'...
copying path '/nix/store/lkmbiidhjgj1h55vil7s5warkwm73838-linux-pam-1.3.1-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/hl1d1c6fjdac9sw7baqic7sfbh1zlkr2-linux-pam-1.3.1-man' from 'https://cache.nixos.org'...
copying path '/nix/store/9v2iq51q4hnczxj5r98gxszdi1b1h2x8-lndir-1.0.3' from 'https://cache.nixos.org'...
copying path '/nix/store/30fgpf56rsr1w0g0xxs8aiyyfqp5vcym-lzo-2.10' from 'https://cache.nixos.org'...
copying path '/nix/store/1n9kpr7b58z93bs6j1wyz167fb4x4lmh-man-db-2.8.6.1' from 'https://cache.nixos.org'...
copying path '/nix/store/2fpz80mr7jzyfyz32fviad8f6xs5b7ym-man-db-2.8.6.1-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/f8si2chqdcpmq879my62d535fyfsm6is-mpfr-4.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/rwz821shh9hddw7di47wrg98s46cclka-nano-4.5' from 'https://cache.nixos.org'...
copying path '/nix/store/g3dly679zav4kx6msdk9db0sfd5n2i98-nano-4.5-info' from 'https://cache.nixos.org'...
copying path '/nix/store/zh39s9z2bbanxs9fdhp01d7irxp1m4wh-ncurses-6.1-20190112-man' from 'https://cache.nixos.org'...
copying path '/nix/store/b5vav4gryl0344fqcyza3bbv08p696xq-neo-2476' from 'https://cache.nixos.org'...
copying path '/nix/store/75yb2lv3mz6qhghr9wx8jn6z16j130kh-net-tools-1.60_p20170221182432' from 'https://cache.nixos.org'...
copying path '/nix/store/gm218mzh6ipym1zlkrss9b1a2hxk3vns-netpbm-10.82.01' from 'https://cache.nixos.org'...
copying path '/nix/store/zqmqrc4q7h2f3mkavsjmprqkd125l0j6-nfs-utils-2.4.1-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/0946r7l6galxvxg929zk3wdhlbgx6v8n-nghttp2-1.39.2-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/n0gy8p37pla1jvbsywhv44n7aj3nd70p-nilfs-utils-2.2.7' from 'https://cache.nixos.org'...
copying path '/nix/store/1nngjam9xqly2cxrkglx5q0pxk4pm5m6-curl-7.66.0' from 'https://cache.nixos.org'...
copying path '/nix/store/8qq2iibsvv6l5cg71h7bkz5pc393lfq5-nix-2.3.1-man' from 'https://cache.nixos.org'...
copying path '/nix/store/45zm4qlg1xw487jnihm25rrlvrpj4xa8-aws-sdk-cpp-1.7.90' from 'https://cache.nixos.org'...
copying path '/nix/store/w3daly7873ipn01zhmcv57xbbvdg9f9m-curl-7.66.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/a0immx04ncbm8q2ik9qikzl72i62h4kj-nix-2.3.1' from 'https://cache.nixos.org'...
copying path '/nix/store/c2g9axzdqs54vcl3y8al3a6h32gy9v1q-nix-bash-completions-0.6.7' from 'https://cache.nixos.org'...
copying path '/nix/store/v91dl8cbrvk1v8camwx2qvab0mjmsni1-nix-2.3.1-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/rj7dxlrqv236l1avwlgsw2ax59fiwi4f-nix-info' from 'https://cache.nixos.org'...
copying path '/nix/store/4w6nchq693z21668179ipzxl6frvzq87-nix.conf' from 'https://cache.nixos.org'...
copying path '/nix/store/mw7mvymc9iqc892vqj8r7qs8sjl9pshm-npth-1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/k1xn3x8n00jh92gwpivr6jb1jm7xfgp6-nspr-4.22' from 'https://cache.nixos.org'...
copying path '/nix/store/y60c2b308wgynd5w23x9js7mnpk56h6v-nss-cacert-3.46.1' from 'https://cache.nixos.org'...
copying path '/nix/store/d1ygyqn1jx6xzjvwg9dm79ra9hd9v8ib-nss-3.46.1' from 'https://cache.nixos.org'...
copying path '/nix/store/dmfghk7s36lm40rd0wdjahi08lx2agnx-libressl-3.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/pdq03ny8ykl15b6qmmmmjvm90x7gkm6m-libcacard-2.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/i7fb9a7mabivw9x7j3ykcr8361rkhqyj-libressl-3.0.2-nc' from 'https://cache.nixos.org'...
copying path '/nix/store/sd1w2qsyyi8wh9zvlh2cbyasa6kii2hx-numactl-2.0.13' from 'https://cache.nixos.org'...
copying path '/nix/store/27v5y8qy40kq5yhg2ki690c290avnp07-onig-6.9.3' from 'https://cache.nixos.org'...
copying path '/nix/store/ibapc87n1ixsp9k4cqwf0jgh0z96yfkp-openexr-2.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/r26dvxmyfi8g9z83v6a2gpxwa8va64cf-jq-1.6-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/am3n216qbkaqhbq4an8873bwk3cnjnb7-openexr-2.3.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/rgjxkvk2yb54r17q0smbdc3mrcmqxlsd-jq-1.6-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/jcdqy0dvigjidqqm6gav9ddzfpmyidn9-openexr-2.3.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/yxmmdlgb22bv13nfx13xqgi4w5ph1zl0-openjpeg-2.3.1' from 'https://cache.nixos.org'...
copying path '/nix/store/c1mlkjkkgr5mv7c8gpllf50bgxa43rpr-openldap-2.4.48' from 'https://cache.nixos.org'...
copying path '/nix/store/b14258c3bbhvln5gaj43i480f3rm7sb2-openjpeg-2.3.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/0sh5b0jf27znkpy9wrzna3yyq4yd78x7-openresolv-3.9.2' from 'https://cache.nixos.org'...
copying path '/nix/store/0jdyhnaz6vlaw9m4z0sfq4pihlj6b1g7-openssh-8.1p1' from 'https://cache.nixos.org'...
copying path '/nix/store/lgdd1ngzir4cgsnf0xnnw3hc777jn4jd-openssl-1.0.2t' from 'https://cache.nixos.org'...
copying path '/nix/store/yf1j5gq5fcln1igj5crv8v0jamcc3cf0-openssl-1.1.1d' from 'https://cache.nixos.org'...
copying path '/nix/store/5a5zpak5v1fgi3n2s09wx7p1r5jf6bdg-optipng-0.7.7' from 'https://cache.nixos.org'...
copying path '/nix/store/0hzmrh4sps7pmjbanjfgh7sfr8li0m4h-coreutils-8.31' from 'https://cache.nixos.org'...
copying path '/nix/store/xsljfrhp7hq2zz9zrbqvqn637b583ydf-orc-0.4.29' from 'https://cache.nixos.org'...
copying path '/nix/store/9fzi2d6rfgbrz8w422v54dv8jw1k45r6-pango-1.43.0' from 'https://cache.nixos.org'...
copying path '/nix/store/z28gsd8q0sgbcz5pz58fsx1jw9f5rbpy-pcre2-10.33' from 'https://cache.nixos.org'...
copying path '/nix/store/a6jdq1g4ly7s2rwxyiywmkccdq92i4v4-gtk+3-3.24.12' from 'https://cache.nixos.org'...
copying path '/nix/store/qv3bfj5s3b9gvj3ipa5m55sh7s4ywjwa-libbytesize-2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/75zaq662pkjxi2ywvfpda56m069b2plm-librsvg-2.46.1' from 'https://cache.nixos.org'...
copying path '/nix/store/dl9inrkdhjjjqg2n51kb509dbix727b0-pcsclite-1.8.25-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/hhgv15fm6z3jypn2cgyycl9di8aci5nz-librsvg-2.46.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/qb98pdkw4b52d3wl5lv2amfxcpiy2p5b-pcsclite-1.8.25' from 'https://cache.nixos.org'...
copying path '/nix/store/71w2hyc8f38jliqim2xi7dsr2i4623j5-perl-5.30.0-man' from 'https://cache.nixos.org'...
copying path '/nix/store/crscs7zndgn64kin4s4mknsf6ya46mp2-gnupg-2.2.17' from 'https://cache.nixos.org'...
copying path '/nix/store/d2fqsxfy85cp039g62svj7ygfyx6lvkd-perl5.30.0-DBI-1.642' from 'https://cache.nixos.org'...
copying path '/nix/store/xj3ncf72380wp7cnbqhb55zyk78dd016-gpgme-1.13.1' from 'https://cache.nixos.org'...
copying path '/nix/store/kz48zlqlqwa2irqi6yfx154ammfczppz-perl5.30.0-DBD-SQLite-1.64' from 'https://cache.nixos.org'...
copying path '/nix/store/fcdxbbbi5ajhkwsq65cmn71da8rrc66s-perl5.30.0-Encode-Locale-1.05' from 'https://cache.nixos.org'...
copying path '/nix/store/mm4qppj05j0zm820mf7qdvxbmjd77qx4-perl5.30.0-File-Slurp-9999.28' from 'https://cache.nixos.org'...
copying path '/nix/store/lgm9ji9akbf3ig9rdxajfjcw1qal69ng-perl5.30.0-HTML-Tagset-3.20' from 'https://cache.nixos.org'...
copying path '/nix/store/r8r0axcx1z01npg4mk55wi6wh0b76ks3-perl5.30.0-HTTP-Date-6.02' from 'https://cache.nixos.org'...
copying path '/nix/store/kkpn00dd6vmzljgv6nxsy4wl5f72yz6l-perl5.30.0-HTML-Parser-3.72' from 'https://cache.nixos.org'...
copying path '/nix/store/0fswam0vpyxgzi4qzinbxs3zi5qvsnp2-perl5.30.0-File-Listing-6.04' from 'https://cache.nixos.org'...
copying path '/nix/store/p7j4iawsip5dfjys2fwfdrankjnlyrns-perl5.30.0-IO-HTML-1.001' from 'https://cache.nixos.org'...
copying path '/nix/store/zq1gzaqm9j3fn2nlq6zndpyhljr5s42s-perl5.30.0-IO-Tty-1.12' from 'https://cache.nixos.org'...
copying path '/nix/store/86qzzjc4fjx4pgx4ghbip8dqr2aqnqj8-perl5.30.0-JSON-4.02' from 'https://cache.nixos.org'...
copying path '/nix/store/s4hwvvsyq4f5qhk39yibsmjs8a08sjcd-perl5.30.0-LWP-MediaTypes-6.04' from 'https://cache.nixos.org'...
copying path '/nix/store/ydwbaqhixzdbzi27ksxl9zyszan8pccd-perl5.30.0-List-Compare-0.53' from 'https://cache.nixos.org'...
copying path '/nix/store/p19q7h2mc4h4aam3sjxcgqh3ypi8w41y-perl5.30.0-String-ShellQuote-1.04' from 'https://cache.nixos.org'...
copying path '/nix/store/09cvrjckb34m9z2ayhhgxwqibp9mny03-perl5.30.0-Term-ReadLine-Gnu-1.36' from 'https://cache.nixos.org'...
copying path '/nix/store/sg311m9k3zi87rragsavswcnkjjl2z4i-perl5.30.0-Test-Needs-0.002006' from 'https://cache.nixos.org'...
copying path '/nix/store/6a4wh7ayg2br71pxrwgz51596cg1jjf7-perl5.30.0-Test-RequiresInternet-0.05' from 'https://cache.nixos.org'...
copying path '/nix/store/4iywjmbsgj5mvj8i4bvmgcrwx40pkfmw-perl5.30.0-Try-Tiny-0.30' from 'https://cache.nixos.org'...
copying path '/nix/store/4qzqhf57b2f1z19jikj83r1f29b297za-perl5.30.0-URI-1.76' from 'https://cache.nixos.org'...
copying path '/nix/store/c5amhpl6zc2vrbrnc9ibavm7miysjgny-perl5.30.0-Test-Fatal-0.014' from 'https://cache.nixos.org'...
copying path '/nix/store/fm49126fqz81n60a6xrxapplk6sx79rd-perl5.30.0-HTTP-Message-6.18' from 'https://cache.nixos.org'...
copying path '/nix/store/yh7hhjlbzn9wjxam22ff2wi9i0kbnk1a-perl5.30.0-Net-HTTP-6.19' from 'https://cache.nixos.org'...
copying path '/nix/store/jchx31zj2mlx2iaam55r3pn463j7kcqm-perl5.30.0-HTTP-Cookies-6.04' from 'https://cache.nixos.org'...
copying path '/nix/store/cnai382fcpw65fjik3ws6ibcl7h8i6al-perl5.30.0-HTTP-Daemon-6.01' from 'https://cache.nixos.org'...
copying path '/nix/store/49k1k00a2k4g3vxz94pa6xfwlg45qg20-perl5.30.0-HTTP-Negotiate-6.01' from 'https://cache.nixos.org'...
copying path '/nix/store/3w8drmbdypyhbybpmbh8wyb5mdbzabzk-perl5.30.0-WWW-RobotRules-6.02' from 'https://cache.nixos.org'...
copying path '/nix/store/8ylf9rpv8b511f6dhqcb232rbm93l9ym-perl5.30.0-XML-NamespaceSupport-1.12' from 'https://cache.nixos.org'...
copying path '/nix/store/rs0qljxvns508xzfn8yzpmmfd0xqm7m1-perl5.30.0-XML-SAX-Base-1.09' from 'https://cache.nixos.org'...
copying path '/nix/store/kq0cb8q0b873xy8raf63h7iyx8v4jlgg-perl5.30.0-XML-Writer-0.625' from 'https://cache.nixos.org'...
copying path '/nix/store/wbrnf0vq7i13ppk83sdv1nn1rwvj4ybz-perl5.30.0-XML-SAX-1.02' from 'https://cache.nixos.org'...
copying path '/nix/store/i6mbp2169vs4b66r6zbr73nmfrsns9r9-perl5.30.0-libwww-perl-6.39' from 'https://cache.nixos.org'...
copying path '/nix/store/6jnl6d7p5mj4d75zg1sd0mdyivnh7mms-perl5.30.0-XML-LibXML-2.0134' from 'https://cache.nixos.org'...
copying path '/nix/store/39jcw0864x0hlvnm445rz3g3bpmgkmy5-perl5.30.0-XML-Parser-2.46' from 'https://cache.nixos.org'...
copying path '/nix/store/n3xwl9z5iw795d912kh6xs08yq15qrxq-popt-1.16' from 'https://cache.nixos.org'...
copying path '/nix/store/lp8zkbdsv1wlas0cmiq3vk10wkl8634p-perl5.30.0-XML-Twig-3.52' from 'https://cache.nixos.org'...
copying path '/nix/store/9m518qfv3lmnwkr86wd2xxvcrqqcfvlc-gptfdisk-1.0.4' from 'https://cache.nixos.org'...
copying path '/nix/store/qxj8vq4ixjmi9ac5y4wf644ympr7haz8-perl5.30.0-Net-DBus-1.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/wg0mdf9s4s68x07dsh9078rvxvl2bd2h-procps-3.3.15' from 'https://cache.nixos.org'...
copying path '/nix/store/6vylr517yyd5zd1f76njg627lavl3g2z-qemu-4.1.0-ga' from 'https://cache.nixos.org'...
copying path '/nix/store/n3nnjq2bzz9snxcp33n6vyr0ivyrx1zm-readline-7.0p5' from 'https://cache.nixos.org'...
copying path '/nix/store/fhkpn9z2gmxb0dsxzqba4p6vii4ndj61-rsync-3.1.3' from 'https://cache.nixos.org'...
copying path '/nix/store/sc9j7ngxn37klhpa30pawikyb1az6xkv-bash-interactive-4.4-p23' from 'https://cache.nixos.org'...
copying path '/nix/store/50rwilclzb8pf2zb9s10nk9vazan6vd5-security-wrapper' from 'https://cache.nixos.org'...
copying path '/nix/store/zmrqjzwb6x73z5w4jabars9wskax5fbk-bash-interactive-4.4-p23-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/9j4q0m4z39bxwjwazk6dy8hwgfnspj73-bash-interactive-4.4-p23-info' from 'https://cache.nixos.org'...
copying path '/nix/store/ggfxn5csw99fd7dbmlpl7knrcwy0ggxh-bash-interactive-4.4-p23-man' from 'https://cache.nixos.org'...
copying path '/nix/store/ivpizah4jjs28im5hzspdfx6a5hnjrw8-shadow-4.7' from 'https://cache.nixos.org'...
copying path '/nix/store/8nr7xy8bg1qn468sl9yrrhr7kwh67xfb-shared-mime-info-1.13.1' from 'https://cache.nixos.org'...
copying path '/nix/store/k7b163mw3qvzndqbfwi70c7v2l27v6wm-shadow-4.7-su' from 'https://cache.nixos.org'...
copying path '/nix/store/r5p6spcqd8snwhn2xq2z8sxhxr4w0zik-simple-dark-gray-bootloader-2018-08-28' from 'https://cache.nixos.org'...
copying path '/nix/store/84m35vdvfqb3dw3qn91nijpw91bljwyi-shadow-4.7-man' from 'https://cache.nixos.org'...
copying path '/nix/store/zyk9fgwmk1p61jnzg4a5v7sdgd02p98g-snappy-1.1.7' from 'https://cache.nixos.org'...
copying path '/nix/store/dj67l0g5sv2cfacry7rfvvn23qg5jima-source' from 'https://cache.nixos.org'...
copying path '/nix/store/xmlfxrwf3aymvdx5rdgkmdmwwvk32n9d-speexdsp-1.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/xclhhlajs3ylzp40hlyrchk6z4vjvc38-spidermonkey-60.9.0' from 'https://cache.nixos.org'...
copying path '/nix/store/2ckc3hc270rw37565ljdjim1i2mzndjc-libpulseaudio-13.0' from 'https://cache.nixos.org'...
copying path '/nix/store/fy912xi7w8ibvzz2dc2aiwqrr6cm7h5v-polkit-0.116' from 'https://cache.nixos.org'...
copying path '/nix/store/cv09r84a01672sdmzgy3iybw24w9y66z-SDL2-2.0.10' from 'https://cache.nixos.org'...
copying path '/nix/store/wrfzngk8sh1y7iay5xgfm18gpmhimwc3-polkit-0.116-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/wyzqd8ymwwy4sqrqb4x8y14ac4bz29kd-strace-5.3' from 'https://cache.nixos.org'...
copying path '/nix/store/8ka35qzc7z2msm3filnn5mzx4nk3b8h3-sudo-1.8.28' from 'https://cache.nixos.org'...
copying path '/nix/store/6n4g3a8m2g0abplaf3b348k35a10maxd-sudoers' from 'https://cache.nixos.org'...
copying path '/nix/store/xsp9mgz12n1fxb40q23zg83f3mngvs55-system-generators' from 'https://cache.nixos.org'...
copying path '/nix/store/k3d3lmlz83mv5py555195dqax0v4mrzw-system-sendmail-1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/nyj2wikypmjk958gkpih2wq6f7k0rhph-systemd-243-man' from 'https://cache.nixos.org'...
copying path '/nix/store/2y0hw3f8qprvwwwzi4ywkiv7pga5s4pm-texinfo-6.5' from 'https://cache.nixos.org'...
copying path '/nix/store/06mrdpb1fldv9v60sgshhn1d1x7w2zbc-texinfo-interactive-6.5' from 'https://cache.nixos.org'...
copying path '/nix/store/75sh26nragvq2nzv46isv2wdmj56pp7x-thin-provisioning-tools-0.7.6' from 'https://cache.nixos.org'...
copying path '/nix/store/agd13w8a2876hiqddxyh0y5d82iza80a-time-1.9' from 'https://cache.nixos.org'...
copying path '/nix/store/363yv11gapzj2fr8sdmf76bi15rwpz5m-tremor-unstable-2018-03-16' from 'https://cache.nixos.org'...
copying path '/nix/store/1arbyzwmxasvm66n003i86jpcbakaxdh-tzdata-2019b' from 'https://cache.nixos.org'...
copying path '/nix/store/ajk5ghygwcj4m21i0gw0krhhp6ws069l-gst-plugins-base-1.16.0' from 'https://cache.nixos.org'...
copying path '/nix/store/44fc2qd8fwvxcqzrpzhd092wyid8svmi-udisks-2.8.4-man' from 'https://cache.nixos.org'...
copying path '/nix/store/pjyyhy1k7irjcpfjfibscr4wk377w9hh-spice-0.14.2' from 'https://cache.nixos.org'...
copying path '/nix/store/a4a4pw1lijw73wgi62q7962b77qgdsyy-usbredir-0.8.0' from 'https://cache.nixos.org'...
copying path '/nix/store/8fnn3a4ac31n95vzgxivprxrn867czd7-util-linux-2.33.2' from 'https://cache.nixos.org'...
copying path '/nix/store/vbkyapmh7dwcqpy74ysjswa6n24kha4x-util-linux-2.33.2-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/v63z0nhj53z1wr71siqd94w02hny2n6m-bcache-tools-1.0.7' from 'https://cache.nixos.org'...
copying path '/nix/store/3abpygfwrqym973s2cw3ggmmx56spd01-fuse-2.9.9' from 'https://cache.nixos.org'...
copying path '/nix/store/3c3bpfsydsm3kqm2m0ga467zknvvb9gg-fuse-3.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/i3mqx82f9l1ixaj6sni8y0x7c3mcmqwa-exfat-1.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ibg9afayc804sxsl9q5szajj73p6l0x7-libndctl-66-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/c6758qqsczz6gy54n2g4f70g11fj4k98-systemd-243' from 'https://cache.nixos.org'...
copying path '/nix/store/jglypw3mzkidlw70lhdz0a0b4w897vz6-util-linux-2.33.2-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/5yvxg0s7g7dfr8p6swwi8rn4byrsa7lf-dbus-1.12.16' from 'https://cache.nixos.org'...
copying path '/nix/store/249j3wqr8yyghsa19dvflbwdf1b2gb0r-lvm2-2.03.01' from 'https://cache.nixos.org'...
copying path '/nix/store/fs1qa2ig5dw4cigw9swyaslrcg3bamsm-dbus-1.12.16-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/7z7496pxm1bsj0ikyvq38vbxq7gfzzpk-cryptsetup-2.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/lmig11l84r2hhbq9n7rnv10ixldsmv7l-lvm2-2.03.01' from 'https://cache.nixos.org'...
copying path '/nix/store/ydc84pvawm6s520q7pj1p3q7lg19k0bq-mdadm-4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/bs163qjvawymxc3hbb2f9svlfjdy50mb-dmraid-1.0.0.rc16' from 'https://cache.nixos.org'...
copying path '/nix/store/nlsq0y0ha1m1mqna6fp2c2fqj0nh3w34-nfs-utils-2.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/7bbgnhrw9b06zhjh724wn0pydwff6d0f-ntfs3g-2017.3.23' from 'https://cache.nixos.org'...
copying path '/nix/store/yxm4lw7q6x9zz7clhghgc53pmxjr8xrz-parted-3.2' from 'https://cache.nixos.org'...
copying path '/nix/store/hmciqhdx87rfap01gnzl8q3hyhn36lqj-system-shutdown' from 'https://cache.nixos.org'...
copying path '/nix/store/mk43isgqgigyngj1c11p2y1cvkbfdpnb-util-linux-2.33.2-man' from 'https://cache.nixos.org'...
copying path '/nix/store/g9ig8ib446w2xa79sxx050fjlklxbr61-vde2-2.3.2' from 'https://cache.nixos.org'...
copying path '/nix/store/jaybzbav9bd8fjxm9ln1w4s7z2vnadlg-virglrenderer-0.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/9g8pj492pfk4rx3namp98sgch342pkml-volume_key-0.3.11' from 'https://cache.nixos.org'...
copying path '/nix/store/xrd48ibzr71v5lvy3frwlc9v97rwv26v-vte-0.58.2' from 'https://cache.nixos.org'...
copying path '/nix/store/6y9z1b3gvbknywyxw6b70laiar6hdpkw-libblockdev-2.23' from 'https://cache.nixos.org'...
copying path '/nix/store/0v742zjgnys6bzxjwnsndhyklashrvns-qemu-host-cpu-only-for-vm-tests-4.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/77ajga2pkkmvvyls6ww3x6amkwp2jf96-x265-3.2' from 'https://cache.nixos.org'...
copying path '/nix/store/l1yh97pxhwkr43vabi3qyvazb63y3fnx-nixos-test-driver' from 'https://cache.nixos.org'...
copying path '/nix/store/71xq6s13ci31rnn140whf6xnsq883vnd-libheif-1.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/7lxxvd1csv3v19ly8z6f8ycmk80wc8xi-xauth-1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/nkia6kkhspsphfjpqwz4y29vw0d0vagb-imagemagick-6.9.10-68' from 'https://cache.nixos.org'...
warning: SQLite database '/nix/var/nix/db/db.sqlite' is busy
copying path '/nix/store/g3qxxbrqna99xvk5bhfzrd1lfrv94dfc-xfsprogs-4.19.0' from 'https://cache.nixos.org'...
copying path '/nix/store/qh09pk3wrid45ywza5xrv7h6hbb4zxg0-imagemagick-6.9.10-68-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ndglyyaxivsshwkd9231wydpm2dc72mj-xfsprogs-4.19.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/szw9vr3599d0michhpj68nzs7drscfw4-xwininfo-1.1.4' from 'https://cache.nixos.org'...
copying path '/nix/store/aivg2mgazfghsw2zdwxfv2zkj2zrrq15-xz-5.2.4-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/z4cirjdjngwq49hgf8d6qzqcjdz4sv3k-xz-5.2.4-man' from 'https://cache.nixos.org'...
copying path '/nix/store/9hikq1r04w5r5rzjbl4hf3xdg0z3phrk-zfs-user-0.8.2-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/v97fgd63bc3srbw0587rnymcayba5crn-zstd-1.4.3' from 'https://cache.nixos.org'...
copying path '/nix/store/wxwf2xlrk9zppjpxc4d0ib534yj9cpjy-grub-2.04' from 'https://cache.nixos.org'...
copying path '/nix/store/3m4psg743fdcqgmq7761r6adny4akmxz-btrfs-progs-5.2.2' from 'https://cache.nixos.org'...
building '/nix/store/aaz2fkar4qznprm2mr4mbnwswxf6xr4m-append-initrd-secrets.drv'...
copying path '/nix/store/5b0j5kaaka4rz0mqbx039likhcdlpnvc-udisks-2.8.4' from 'https://cache.nixos.org'...
building '/nix/store/2qvvz463rj29grgf4zknlqjfv6lzfpzv-audit-disable.drv'...
building '/nix/store/l93p4nzm5360xnmp3xs7b9a0wzxzvx7n-audit-stop.drv'...
building '/nix/store/3xg3x0hbzg2b60b515ppwk5l4hrn0pz5-client.conf.drv'...
building '/nix/store/7r63j4zji65w98z9kwzh14bscfli6izq-command-not-found.drv'...
building '/nix/store/lccd2kiql7d1b2ay9pa84466v8wbhpgw-container-init.drv'...
building '/nix/store/r2r1bw508hn4i54ll5kb953ymqp0lzrl-dbus-catalog.xml.drv'...
building '/nix/store/as5m3vvdlm6mmm04pa4qn2ha21dxi2n7-dhcpcd.conf.drv'...
building '/nix/store/36m0aqlqm3ik7d7v5dnff4gli1cz1rpz-dhcpcd.exit-hook.drv'...
building '/nix/store/4fy3q6fa3scn55bl00g7g5nl79hjv5p9-etc-10-nixos.rules.drv'...
building '/nix/store/40rid4bpb27j5xn8ki09ng47is0yhy6m-etc-60-nixos.conf.drv'...
building '/nix/store/4hfc80zljyi1w07fqb3akk3fhpafpmk7-etc-bashrc.drv'...
building '/nix/store/7hvdvvms8ywafvksap271ah4ndhgvdfa-etc-coredump.conf.drv'...
building '/nix/store/7jylk69d1jgpchxnhr7ihy8hb8ypds26-etc-fstab.drv'...
building '/nix/store/aqyf0ymvxg4s6iss7b65hs6h9w99dwzx-etc-fuse.conf.drv'...
building '/nix/store/yyss72ldcbmf3gk06m89lzxi8g203csq-etc-host.conf.drv'...
building '/nix/store/cafgzwrjqwhga2p37b7wagiymrp2xjyv-etc-hostname.drv'...
building '/nix/store/nkf0n676fg8scr0m01zznpxm0qy3wrg8-etc-hosts.drv'...
building '/nix/store/gzvfpqgcjgwb3i53s37llkz1svwqhbni-etc-journald.conf.drv'...
building '/nix/store/scmpf338ikjykysw1d52c55cvaci0dk4-etc-logind.conf.drv'...
building '/nix/store/lavpspl78j6vlkbfggcqvb50m0ihbkij-etc-nanorc.drv'...
building '/nix/store/7a7b5g60jchhfzrps8rr8bmy4jij5i3n-etc-nixos.conf.drv'...
building '/nix/store/xs1xi0js5am5ljb4aly2vs2dffqc46b2-etc-nscd.conf.drv'...
building '/nix/store/r4fms1dyjgx1lrjj2yj634670fg0hpaw-etc-nsswitch.conf.drv'...
building '/nix/store/7j6igj95sr1k8snvcanqpz92y35gl1nv-etc-os-release.drv'...
building '/nix/store/8i07kgbxjyfk1ngww4z14a22h4xyv6c8-etc-resolvconf.conf.drv'...
building '/nix/store/r48v2v4czysdrw47mbm87i6wfwjjfxyl-etc-shells.drv'...
building '/nix/store/7d5q0cg4rnlav1fixf7kfs41ikj16rc8-etc-sleep.conf.drv'...
building '/nix/store/nh8pv0l3wvbbkyhxj8489a6wq2i4975h-etc-ssh_config.drv'...
building '/nix/store/61qmrv9x53sxjiw1hf70ymmfxgbzy6kn-etc-ssh_known_hosts.drv'...
building '/nix/store/q770agw86yl80fiazfsnz20ml3x1vxb6-etc-subgid.drv'...
building '/nix/store/a6ccpsyzhs8rkd6l2rmp16q4y8zgbv9j-etc-subuid.drv'...
building '/nix/store/dnwxkgaai8nxjjyzp1466amj6ikj8zpi-etc-system.conf.drv'...
building '/nix/store/wpd4qlasfg1s26z9986czniiw88y97bz-etc-user.conf.drv'...
building '/nix/store/wlrjrpc2x5lvpivm1829p09l8gch672l-extra-hwdb-file.drv'...
building '/nix/store/d4h1m56hqnhpbfacy1g6ih9i7ma5nl06-extra-udev-rules.drv'...
building '/nix/store/ik7a6wawfc5rgp3rk3n4ffc7ap2fm45r-fc-10-nixos-rendering.conf.drv'...
building '/nix/store/r3wp6wwinikw7dwh7xbnl6364im2jq3c-fc-52-nixos-default-fonts.conf.drv'...
building '/nix/store/wvcrwkxsg66rfb409mfs7cjrfskxkvra-fc-53-nixos-reject-type1.conf.drv'...
building '/nix/store/58x7dpdhhq5zqs1dh1q9zg0k7p9f9r68-fc-53-no-bitmaps.conf.drv'...
building '/nix/store/2ni4v1aq78hy17vrg0pw0i0qm567gv0s-firewall-start.drv'...
building '/nix/store/addfk7zjynf8xbsb63dww9i5bcyckz3w-firewall-stop.drv'...
building '/nix/store/bbdx5sspwq9k7akp22zq0053i6xfj5y1-firmware.drv'...
created 0 symlinks in user environment
building '/nix/store/y6qz4hnbswzzvxbmrdy3w6ywwry3a6mq-firewall-reload.drv'...
building '/nix/store/i2x6ysk8w5jmjapcaxwm44kq4vn726d5-etc-nixos.conf.drv'...
building '/nix/store/p7xgzgq4g31af58hnlajmgs3q4bh7ail-grub-config.xml.drv'...
building '/nix/store/7f3b8nb9hscckrc7bdxrcycv0hanmy0s-install-grub.pl.drv'...
building '/nix/store/bpqjya4hn95a0wi623rsdraya8l5d4xi-ipv6-privacy-extensions.rules.drv'...
building '/nix/store/fzhz25dvyclba7xzryf7gmmfzjyv62sb-install-grub.sh.drv'...
building '/nix/store/c23g6jssl47a5kmkw8k94q5ljiranjb9-ipv6-privacy-extensions.rules.drv'...
building '/nix/store/5hkg8fanf45q7qnr9l4b424cpplx53lw-issue.drv'...
building '/nix/store/7bl6jb1qnn6r2lp8mygcnm3hjzavrs6z-hwdb.bin.drv'...
Adding hwdb files for package /nix/store/c6758qqsczz6gy54n2g4f70g11fj4k98-systemd-243
Adding hwdb files for package /nix/store/ydc84pvawm6s520q7pj1p3q7lg19k0bq-mdadm-4.1
Adding hwdb files for package /nix/store/hy6zc7a2ghmhc1si88cbxcym26jn1y1g-ipv6-privacy-extensions.rules
Adding hwdb files for package /nix/store/xbilff0ykg4jnnifqw0yf3vaxhqilpvf-ipv6-privacy-extensions.rules
Adding hwdb files for package /nix/store/249j3wqr8yyghsa19dvflbwdf1b2gb0r-lvm2-2.03.01
Adding hwdb files for package /nix/store/v63z0nhj53z1wr71siqd94w02hny2n6m-bcache-tools-1.0.7
Adding hwdb files for package /nix/store/5b0j5kaaka4rz0mqbx039likhcdlpnvc-udisks-2.8.4
Adding hwdb files for package /nix/store/5qfk2f8r4nxb82bhgkp4j0mqfc6pd2dc-extra-udev-rules
Adding hwdb files for package /nix/store/4vqinnn4nvvbsnqbp1apqjf88mdl2fnn-extra-hwdb-file
Generating hwdb database...

building '/nix/store/d4m1s9fabvavfryg3p9j9cx0gpc2d1ys-kbd-env.drv'...
created 355 symlinks in user environment
building '/nix/store/kr6vnbzq9dssg9cw0ln48wzrl91lvs4s-kernel-modules.drv'...
created 3 symlinks in user environment
/nix/store/v6za7w484cg7f1ppvziidvpdvmrqyzpx-stdenv-linux/setup: line 312: pkgBuildAccumVars: readonly variable
/nix/store/v6za7w484cg7f1ppvziidvpdvmrqyzpx-stdenv-linux/setup: line 313: pkgHostAccumVars: readonly variable
/nix/store/v6za7w484cg7f1ppvziidvpdvmrqyzpx-stdenv-linux/setup: line 314: pkgTargetAccumVars: readonly variable
/nix/store/v6za7w484cg7f1ppvziidvpdvmrqyzpx-stdenv-linux/setup: line 316: pkgAccumVarVars: readonly variable
/nix/store/v6za7w484cg7f1ppvziidvpdvmrqyzpx-stdenv-linux/setup: line 325: pkgBuildHookVars: readonly variable
/nix/store/v6za7w484cg7f1ppvziidvpdvmrqyzpx-stdenv-linux/setup: line 326: pkgHostHookVars: readonly variable
/nix/store/v6za7w484cg7f1ppvziidvpdvmrqyzpx-stdenv-linux/setup: line 327: pkgTargetHookVars: readonly variable
/nix/store/v6za7w484cg7f1ppvziidvpdvmrqyzpx-stdenv-linux/setup: line 329: pkgHookVarVars: readonly variable
/nix/store/v6za7w484cg7f1ppvziidvpdvmrqyzpx-stdenv-linux/setup: line 345: propagatedBuildDepFiles: readonly variable
/nix/store/v6za7w484cg7f1ppvziidvpdvmrqyzpx-stdenv-linux/setup: line 346: propagatedHostDepFiles: readonly variable
/nix/store/v6za7w484cg7f1ppvziidvpdvmrqyzpx-stdenv-linux/setup: line 347: propagatedTargetDepFiles: readonly variable
/nix/store/v6za7w484cg7f1ppvziidvpdvmrqyzpx-stdenv-linux/setup: line 348: propagatedDepFilesVars: readonly variable
/nix/store/v6za7w484cg7f1ppvziidvpdvmrqyzpx-stdenv-linux/setup: line 351: allPlatOffsets: readonly variable
kernel version is 4.19.81
building '/nix/store/mynsfd3xgcr9g0jd7gmydsph9nvasl1m-local-cmds.drv'...
building '/nix/store/l5dcc8x56q38krdl65r7jk7zlh8q1mml-locale.conf.drv'...
building '/nix/store/p4s614ic8dsx3incn9v2jf59vvnjad64-login.defs.drv'...
building '/nix/store/py8cjjsyyxi90sxfw73cx7gka3i1g22x-mounts.sh.drv'...
building '/nix/store/zbgd5fm1957f4xi198sqygspbl188amb-nixos-build-vms.drv'...
building '/nix/store/md83ri3fjjh7s888zi3mmjfmskh5hmpx-nixos-container.drv'...
building '/nix/store/3r4hwxg1afhrp6lchv31s8h2w379dr1g-nixos-enter.drv'...
building '/nix/store/f69qnyg5cv3l1x02j2qb7gw8cigz5p6s-nixos-generate-config.drv'...
building '/nix/store/cxgyx427l65mbakgi17dcjkfillcvwdx-nixos-install.drv'...
building '/nix/store/sxyc2zz7bsrbl771v7qmv2nvyif13w29-nixos-option.drv'...
building '/nix/store/5ixjy4k5p33shnnap68anz62s5xj3wdx-nixos-rebuild.drv'...
building '/nix/store/94hsa2y0fx6rlhxifxh3gs2lfjz1gk5f-nixos-version.drv'...
building '/nix/store/6a24kbla01dx6794jnb74ivdc3hridgv-nixos.conf.drv'...
building '/nix/store/njmxbf13mk0zqx8h8q2mfphnnf6zpvxx-noto-fonts-emoji-unstable-2019-10-22.drv'...
unpacking sources
unpacking source archive /nix/store/dj67l0g5sv2cfacry7rfvvn23qg5jima-source
source root is source
patching sources
patching script interpreter paths in flag_glyph_name.py
flag_glyph_name.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/zdh16dcvjw99ybam59zd2ijb6bx138j0-python3-3.7.5/bin/python3"
configuring
no configure script, doing nothing
building
build flags: -j8 -l8 SHELL=/nix/store/zavn4np1jvm79f0rafkv0p1mrag09qkz-bash-4.4-p23/bin/bash
which: no zopflipng in (/nix/store/x9sqcz3xdv80sna0wp60kjidqxysb502-pngquant-2.12.5/bin:/nix/store/5a5zpak5v1fgi3n2s09wx7p1r5jf6bdg-optipng-0.7.7/bin:/nix/store/i70b2gpwi9l3cqybqfrgdxj1a0j4qgmw-which-2.21/bin:/nix/store/804an3q40sc2kvvyrdjakblpbrh2qwff-cairo-1.16.0-dev/bin:/nix/store/cjz2p9fv2gczlx5b5s2y60hx5b07v929-freetype-2.10.1-dev/bin:/nix/store/dhvf0bhjynghdpay0b6lpds1msxal4z8-bzip2-1.0.6.0.1-bin/bin:/nix/store/acdwh5hnl463m3r5kjhjmf5xpsgczx17-libpng-apng-1.6.37-dev/bin:/nix/store/6r6v7qzd871g70f6x19hgchgai0y7grb-fontconfig-2.12.6-bin/bin:/nix/store/1vn9nkl2h9qj4v95fa2z7lx3g41r5fq9-expat-2.2.8-dev/bin:/nix/store/zl86zycbnngjr3qvif5bp865ivdgn3ma-glib-2.62.1-dev/bin:/nix/store/8q5821w42xx5qqyl35h5b5fha6jynpk8-gettext-0.19.8.1/bin:/nix/store/3my0v6dwndxd2rgmhj8vx27rb2cgf0rq-glib-2.62.1-bin/bin:/nix/store/msvdi3zrfdxah6arc1gahi9m2rv9qdci-glib-2.62.1/bin:/nix/store/xqy71s4d455bj58xyhx0vih83vfglqvy-pkg-config-0.29.2/bin:/nix/store/qh09pk3wrid45ywza5xrv7h6hbb4zxg0-imagemagick-6.9.10-68-dev/bin:/nix/store/73vrvqyshxv0x2knk4q9f42ldkn9a25s-libjpeg-turbo-2.0.3-bin/bin:/nix/store/wmdnnr6p9ls7bkqgmxha9x54al03gnvi-xz-5.2.4-bin/bin:/nix/store/wh3x036pmafypz21gkljlp2kzrmdqj93-libtiff-4.0.10-bin/bin:/nix/store/vf7l2sya3v3qm1n5rf6v76d5jfq15k7r-lcms2-2.9-bin/bin:/nix/store/ayb4w94qfh68a6yqwn0hwhiv2y72ari2-fftw-double-3.3.8-dev/bin:/nix/store/8qybnbcdwahlwawjkl0lsqmna0gxjimr-libwebp-1.0.3/bin:/nix/store/nkia6kkhspsphfjpqwz4y29vw0d0vagb-imagemagick-6.9.10-68/bin:/nix/store/zdh16dcvjw99ybam59zd2ijb6bx138j0-python3-3.7.5/bin:/nix/store/bm53jvadz52sl9rsp0qc6mk9yrpgg7hc-python3.7-fonttools-4.0.2/bin:/nix/store/56mgwa70g5i92vk4d1dza54yljh0vqfd-python3.7-nototools-unstable-2019-10-21/bin:/nix/store/m7raa8sp32hhfi7inlklh9sl93li15yc-python3.7-numpy-1.17.3/bin:/nix/store/9ijs5kcq4ypjvmyw03bgbi5m8b8dg5hn-patchelf-0.9/bin:/nix/store/5yyx688q9qxhb4ypawq7v80fm3ix27dm-gcc-wrapper-8.3.0/bin:/nix/store/yvzq185jfr4vj74a9h4ap4dj4nnqbx7l-gcc-8.3.0/bin:/nix/store/9ixhrn06mq3hxsqq9hwvv2kjah4fzx99-glibc-2.27-bin/bin:/nix/store/q04zcsq3aib7ksbzjvm4ajipf7igjm4d-coreutils-8.31/bin:/nix/store/1793hymip23cdlhbj1wiay1ys25cbmvm-binutils-wrapper-2.31.1/bin:/nix/store/cg0k49h66nkdqx6ccwnqr0i4q0fnfznc-binutils-2.31.1/bin:/nix/store/9ixhrn06mq3hxsqq9hwvv2kjah4fzx99-glibc-2.27-bin/bin:/nix/store/q04zcsq3aib7ksbzjvm4ajipf7igjm4d-coreutils-8.31/bin:/nix/store/804an3q40sc2kvvyrdjakblpbrh2qwff-cairo-1.16.0-dev/bin:/nix/store/cjz2p9fv2gczlx5b5s2y60hx5b07v929-freetype-2.10.1-dev/bin:/nix/store/dhvf0bhjynghdpay0b6lpds1msxal4z8-bzip2-1.0.6.0.1-bin/bin:/nix/store/acdwh5hnl463m3r5kjhjmf5xpsgczx17-libpng-apng-1.6.37-dev/bin:/nix/store/6r6v7qzd871g70f6x19hgchgai0y7grb-fontconfig-2.12.6-bin/bin:/nix/store/1vn9nkl2h9qj4v95fa2z7lx3g41r5fq9-expat-2.2.8-dev/bin:/nix/store/zl86zycbnngjr3qvif5bp865ivdgn3ma-glib-2.62.1-dev/bin:/nix/store/8q5821w42xx5qqyl35h5b5fha6jynpk8-gettext-0.19.8.1/bin:/nix/store/3my0v6dwndxd2rgmhj8vx27rb2cgf0rq-glib-2.62.1-bin/bin:/nix/store/msvdi3zrfdxah6arc1gahi9m2rv9qdci-glib-2.62.1/bin:/nix/store/q04zcsq3aib7ksbzjvm4ajipf7igjm4d-coreutils-8.31/bin:/nix/store/cb9ij6f9ib5a5v3nwypszcqbm0m8pqxw-findutils-4.7.0/bin:/nix/store/iz1irnfg1qlz59qg0fgfw8mi9ywmbkzm-diffutils-3.7/bin:/nix/store/5bzp9gfa14j4a1rbxxf6d574a4qgmqi9-gnused-4.7/bin:/nix/store/nhpssqg3k8w4h4cybrgr8cz6sy94dqq1-gnugrep-3.3/bin:/nix/store/3i7fs0qdp6a7yyzd2yshc9sadhlgriqy-gawk-5.0.1/bin:/nix/store/bbdh4rycyp2m06sl6sqbg3d82521kk5k-gnutar-1.32/bin:/nix/store/ryq3kb1a508yxy9z4jpqj5n55l78jplz-gzip-1.10/bin:/nix/store/dhvf0bhjynghdpay0b6lpds1msxal4z8-bzip2-1.0.6.0.1-bin/bin:/nix/store/330q2c9q8bjgfg9yk3zhgjfb0ak5c5xc-gnumake-4.2.1/bin:/nix/store/zavn4np1jvm79f0rafkv0p1mrag09qkz-bash-4.4-p23/bin:/nix/store/w5mnmpfdix38wrh7fis9pskkhl613kaf-patch-2.7.6/bin:/nix/store/wmdnnr6p9ls7bkqgmxha9x54al03gnvi-xz-5.2.4-bin/bin)
mkdir -p "build/emoji"
mkdir -p "build/quantized_pngs"
mkdir -p "build/compressed_pngs"
using optipng
gcc waveflag.c -o waveflag -std=c99 -Wall -Wextra `pkg-config --cflags --libs cairo` -lm `pkg-config --libs cairo`
mkdir -p "build/flags"
mkdir -p "build/resized_flags"
mkdir -p "build/renamed_flags"
reuse build/emoji/emoji_u1f533.png
reuse build/emoji/emoji_u1f3fb.png
reuse build/emoji/emoji_u1f7e5.png
reuse build/emoji/emoji_u1fa82.png
reuse build/emoji/emoji_u1f3fc.png
reuse build/emoji/emoji_u1f3fe.png
reuse build/emoji/emoji_u1f7e8.png
cannot process alias fe82b -> unknown_flag
ttx "NotoColorEmoji.tmpl.ttx"
Compiling "NotoColorEmoji.tmpl.ttx" to "NotoColorEmoji.tmpl.ttf"...
Parsing 'GlyphOrder' table...
Parsing 'head' table...
Parsing 'hhea' table...
Parsing 'maxp' table...
Parsing 'OS/2' table...
Parsing 'hmtx' table...
Parsing 'cmap' table...
Parsing 'name' table...
Parsing 'post' table...
Parsing 'GSUB' table...
Parsing 'vhea' table...
Parsing 'vmtx' table...

Loaded font 'NotoColorEmoji.tmpl.ttf'.
Font metrics: upem=2048 ascent=1900 descent=500.

Looking for images matching 'build/compressed_pngs/emoji_u*.png'.
Found images for 3071 characters in 'build/compressed_pngs/emoji_u*.png'.
Embedding images for 3071 glyphs for this strike.
Strike ppem set to 109.

CBDT table synthesized: 9705875 bytes.
CBLC table synthesized: 12400 bytes.

Dropped outline ('glyf', 'CFF ') and related tables.
Output font 'NotoColorEmoji.ttf' generated.
rm build/emoji/emoji_u1f4f9.png NotoColorEmoji.tmpl.ttx
glibPreInstallPhase
glibPreInstallPhase
installing
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d4v81s7hr390i22s4hfr98v2lyn0sx8n-noto-fonts-emoji-unstable-2019-10-22
strip is /nix/store/cg0k49h66nkdqx6ccwnqr0i4q0fnfznc-binutils-2.31.1/bin/strip
patching script interpreter paths in /nix/store/d4v81s7hr390i22s4hfr98v2lyn0sx8n-noto-fonts-emoji-unstable-2019-10-22
checking for references to /build/ in /nix/store/d4v81s7hr390i22s4hfr98v2lyn0sx8n-noto-fonts-emoji-unstable-2019-10-22...
building '/nix/store/ijancdd5rsj4accwbmwq9mb1ykrc7qx6-other.pam.drv'...
building '/nix/store/9h5k64myprn9aj4i9dfi0baa3hard9ih-fc-cache.drv'...
Fontconfig warning: "/nix/store/byksrfrqv01iimaqv6k817ipyj4zvlmn-fontconfig-2.10.2/etc/fonts/fonts.conf", line 26: empty font directory name ignored
/.local/share/fonts: skipping, no such directory
/nix/store/d4v81s7hr390i22s4hfr98v2lyn0sx8n-noto-fonts-emoji-unstable-2019-10-22: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/d4v81s7hr390i22s4hfr98v2lyn0sx8n-noto-fonts-emoji-unstable-2019-10-22/share: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/d4v81s7hr390i22s4hfr98v2lyn0sx8n-noto-fonts-emoji-unstable-2019-10-22/share/fonts: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/d4v81s7hr390i22s4hfr98v2lyn0sx8n-noto-fonts-emoji-unstable-2019-10-22/share/fonts/noto: caching, new cache contents: 2 fonts, 0 dirs
/nix/store/16pln0qv68dbxd8qlqhzig68dkzjyw8i-cantarell-fonts-0.111: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/16pln0qv68dbxd8qlqhzig68dkzjyw8i-cantarell-fonts-0.111/share: caching, new cache contents: 0 fonts, 2 dirs
/nix/store/16pln0qv68dbxd8qlqhzig68dkzjyw8i-cantarell-fonts-0.111/share/fonts: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/16pln0qv68dbxd8qlqhzig68dkzjyw8i-cantarell-fonts-0.111/share/fonts/cantarell: caching, new cache contents: 5 fonts, 0 dirs
/nix/store/16pln0qv68dbxd8qlqhzig68dkzjyw8i-cantarell-fonts-0.111/share/metainfo: caching, new cache contents: 0 fonts, 0 dirs
/nix/store/5n0jyah2y6vhn184j584lrb2gkckqlml-twitter-color-emoji-12.1.2: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/5n0jyah2y6vhn184j584lrb2gkckqlml-twitter-color-emoji-12.1.2/share: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/5n0jyah2y6vhn184j584lrb2gkckqlml-twitter-color-emoji-12.1.2/share/fonts: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/5n0jyah2y6vhn184j584lrb2gkckqlml-twitter-color-emoji-12.1.2/share/fonts/truetype: caching, new cache contents: 1 fonts, 0 dirs
/nix/store/6105i8mfqzjkz0y1rhynb34vr9hqg5sl-source-code-pro-2.030: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/6105i8mfqzjkz0y1rhynb34vr9hqg5sl-source-code-pro-2.030/share: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/6105i8mfqzjkz0y1rhynb34vr9hqg5sl-source-code-pro-2.030/share/fonts: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/6105i8mfqzjkz0y1rhynb34vr9hqg5sl-source-code-pro-2.030/share/fonts/opentype: caching, new cache contents: 14 fonts, 0 dirs
/nix/store/pmcag8y2y0jw65wcyjx7b2p9p12kbri3-gentium-5.000: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/pmcag8y2y0jw65wcyjx7b2p9p12kbri3-gentium-5.000/share: caching, new cache contents: 0 fonts, 2 dirs
/nix/store/pmcag8y2y0jw65wcyjx7b2p9p12kbri3-gentium-5.000/share/doc: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/pmcag8y2y0jw65wcyjx7b2p9p12kbri3-gentium-5.000/share/doc/gentium-5.000: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/pmcag8y2y0jw65wcyjx7b2p9p12kbri3-gentium-5.000/share/doc/gentium-5.000/documentation: caching, new cache contents: 0 fonts, 0 dirs
/nix/store/pmcag8y2y0jw65wcyjx7b2p9p12kbri3-gentium-5.000/share/fonts: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/pmcag8y2y0jw65wcyjx7b2p9p12kbri3-gentium-5.000/share/fonts/truetype: caching, new cache contents: 2 fonts, 0 dirs
/nix/store/w3jxic614hn0wgdn315lmh9zlmk8ww7l-font-bh-lucidatypewriter-100dpi-1.0.3: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/w3jxic614hn0wgdn315lmh9zlmk8ww7l-font-bh-lucidatypewriter-100dpi-1.0.3/lib: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/w3jxic614hn0wgdn315lmh9zlmk8ww7l-font-bh-lucidatypewriter-100dpi-1.0.3/lib/X11: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/w3jxic614hn0wgdn315lmh9zlmk8ww7l-font-bh-lucidatypewriter-100dpi-1.0.3/lib/X11/fonts: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/w3jxic614hn0wgdn315lmh9zlmk8ww7l-font-bh-lucidatypewriter-100dpi-1.0.3/lib/X11/fonts/100dpi: caching, new cache contents: 28 fonts, 0 dirs
/nix/store/48m0m8hvlw492kiq99rplmr7h81lfd4n-font-bh-lucidatypewriter-75dpi-1.0.3: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/48m0m8hvlw492kiq99rplmr7h81lfd4n-font-bh-lucidatypewriter-75dpi-1.0.3/lib: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/48m0m8hvlw492kiq99rplmr7h81lfd4n-font-bh-lucidatypewriter-75dpi-1.0.3/lib/X11: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/48m0m8hvlw492kiq99rplmr7h81lfd4n-font-bh-lucidatypewriter-75dpi-1.0.3/lib/X11/fonts: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/48m0m8hvlw492kiq99rplmr7h81lfd4n-font-bh-lucidatypewriter-75dpi-1.0.3/lib/X11/fonts/75dpi: caching, new cache contents: 28 fonts, 0 dirs
/nix/store/0djwwc36p0q1xf5qbdd59kpza0s7v00q-dejavu-fonts-2.37: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/0djwwc36p0q1xf5qbdd59kpza0s7v00q-dejavu-fonts-2.37/share: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/0djwwc36p0q1xf5qbdd59kpza0s7v00q-dejavu-fonts-2.37/share/fonts: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/0djwwc36p0q1xf5qbdd59kpza0s7v00q-dejavu-fonts-2.37/share/fonts/truetype: caching, new cache contents: 22 fonts, 0 dirs
/nix/store/y1hybm8h1kln0hg06c42m4g1wsblc0ig-freefont-ttf-20120503: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/y1hybm8h1kln0hg06c42m4g1wsblc0ig-freefont-ttf-20120503/share: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/y1hybm8h1kln0hg06c42m4g1wsblc0ig-freefont-ttf-20120503/share/fonts: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/y1hybm8h1kln0hg06c42m4g1wsblc0ig-freefont-ttf-20120503/share/fonts/truetype: caching, new cache contents: 12 fonts, 0 dirs
/nix/store/dbn507rrsmgmdxwknhb3554nmkl0kvgi-gyre-fonts-2.005: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/dbn507rrsmgmdxwknhb3554nmkl0kvgi-gyre-fonts-2.005/share: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/dbn507rrsmgmdxwknhb3554nmkl0kvgi-gyre-fonts-2.005/share/fonts: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/dbn507rrsmgmdxwknhb3554nmkl0kvgi-gyre-fonts-2.005/share/fonts/truetype: caching, new cache contents: 33 fonts, 0 dirs
/nix/store/pmd2fyy8yj73ab2p8gpcdhvdm5wrkn1a-liberation-fonts-2.00.4: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/pmd2fyy8yj73ab2p8gpcdhvdm5wrkn1a-liberation-fonts-2.00.4/share: caching, new cache contents: 0 fonts, 2 dirs
/nix/store/pmd2fyy8yj73ab2p8gpcdhvdm5wrkn1a-liberation-fonts-2.00.4/share/doc: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/pmd2fyy8yj73ab2p8gpcdhvdm5wrkn1a-liberation-fonts-2.00.4/share/doc/liberation-fonts-2.00.4: caching, new cache contents: 0 fonts, 0 dirs
/nix/store/pmd2fyy8yj73ab2p8gpcdhvdm5wrkn1a-liberation-fonts-2.00.4/share/fonts: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/pmd2fyy8yj73ab2p8gpcdhvdm5wrkn1a-liberation-fonts-2.00.4/share/fonts/truetype: caching, new cache contents: 12 fonts, 0 dirs
/nix/store/lhzlkpkayzymbj2886s6x28ims9as18q-font-bh-100dpi-1.0.3: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/lhzlkpkayzymbj2886s6x28ims9as18q-font-bh-100dpi-1.0.3/lib: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/lhzlkpkayzymbj2886s6x28ims9as18q-font-bh-100dpi-1.0.3/lib/X11: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/lhzlkpkayzymbj2886s6x28ims9as18q-font-bh-100dpi-1.0.3/lib/X11/fonts: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/lhzlkpkayzymbj2886s6x28ims9as18q-font-bh-100dpi-1.0.3/lib/X11/fonts/100dpi: caching, new cache contents: 112 fonts, 0 dirs
/nix/store/4ygy5zh80yd41xz17k509gn7qlssxmz4-font-misc-misc-1.1.2: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/4ygy5zh80yd41xz17k509gn7qlssxmz4-font-misc-misc-1.1.2/lib: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/4ygy5zh80yd41xz17k509gn7qlssxmz4-font-misc-misc-1.1.2/lib/X11: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/4ygy5zh80yd41xz17k509gn7qlssxmz4-font-misc-misc-1.1.2/lib/X11/fonts: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/4ygy5zh80yd41xz17k509gn7qlssxmz4-font-misc-misc-1.1.2/lib/X11/fonts/misc: caching, new cache contents: 47 fonts, 0 dirs
/nix/store/cd7r7nf6gskfh6xhbnwdcr8xn68va471-font-cursor-misc-1.0.3: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/cd7r7nf6gskfh6xhbnwdcr8xn68va471-font-cursor-misc-1.0.3/lib: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/cd7r7nf6gskfh6xhbnwdcr8xn68va471-font-cursor-misc-1.0.3/lib/X11: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/cd7r7nf6gskfh6xhbnwdcr8xn68va471-font-cursor-misc-1.0.3/lib/X11/fonts: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/cd7r7nf6gskfh6xhbnwdcr8xn68va471-font-cursor-misc-1.0.3/lib/X11/fonts/misc: caching, new cache contents: 1 fonts, 0 dirs
/nix/store/nyx1r5a0vnw0s84p8nh1mqcln89rm3rl-unifont-12.1.03: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/nyx1r5a0vnw0s84p8nh1mqcln89rm3rl-unifont-12.1.03/share: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/nyx1r5a0vnw0s84p8nh1mqcln89rm3rl-unifont-12.1.03/share/fonts: caching, new cache contents: 1 fonts, 1 dirs
/nix/store/nyx1r5a0vnw0s84p8nh1mqcln89rm3rl-unifont-12.1.03/share/fonts/truetype: caching, new cache contents: 1 fonts, 0 dirs
/var/cache/fontconfig: not cleaning non-existent cache directory
/.cache/fontconfig: not cleaning non-existent cache directory
/nix/store/vyvrmm303y04958dk83l5996ff7da04r-fc-cache: cleaning cache directory
fc-cache: succeeded
building '/nix/store/aadhq1a4pccppkgqkxjng6g1ifwfhq1w-fc-cache.drv'...
/nix/store/m1drjm8hayclzdini2sw3plxy9qf5mpd-dejavu-fonts-minimal-2.37: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/m1drjm8hayclzdini2sw3plxy9qf5mpd-dejavu-fonts-minimal-2.37/share: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/m1drjm8hayclzdini2sw3plxy9qf5mpd-dejavu-fonts-minimal-2.37/share/fonts: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/m1drjm8hayclzdini2sw3plxy9qf5mpd-dejavu-fonts-minimal-2.37/share/fonts/truetype: skipping, existing cache is valid: 1 fonts, 0 dirs
/nix/var/nix/profiles/default/lib/X11/fonts: skipping, no such directory
/nix/var/nix/profiles/default/share/fonts: skipping, no such directory
/nix/store/d4v81s7hr390i22s4hfr98v2lyn0sx8n-noto-fonts-emoji-unstable-2019-10-22: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/d4v81s7hr390i22s4hfr98v2lyn0sx8n-noto-fonts-emoji-unstable-2019-10-22/share: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/d4v81s7hr390i22s4hfr98v2lyn0sx8n-noto-fonts-emoji-unstable-2019-10-22/share/fonts: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/d4v81s7hr390i22s4hfr98v2lyn0sx8n-noto-fonts-emoji-unstable-2019-10-22/share/fonts/noto: skipping, existing cache is valid: 2 fonts, 0 dirs
/nix/store/16pln0qv68dbxd8qlqhzig68dkzjyw8i-cantarell-fonts-0.111: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/16pln0qv68dbxd8qlqhzig68dkzjyw8i-cantarell-fonts-0.111/share: skipping, existing cache is valid: 0 fonts, 2 dirs
/nix/store/16pln0qv68dbxd8qlqhzig68dkzjyw8i-cantarell-fonts-0.111/share/fonts: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/16pln0qv68dbxd8qlqhzig68dkzjyw8i-cantarell-fonts-0.111/share/fonts/cantarell: skipping, existing cache is valid: 5 fonts, 0 dirs
/nix/store/16pln0qv68dbxd8qlqhzig68dkzjyw8i-cantarell-fonts-0.111/share/metainfo: skipping, existing cache is valid: 0 fonts, 0 dirs
/nix/store/5n0jyah2y6vhn184j584lrb2gkckqlml-twitter-color-emoji-12.1.2: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/5n0jyah2y6vhn184j584lrb2gkckqlml-twitter-color-emoji-12.1.2/share: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/5n0jyah2y6vhn184j584lrb2gkckqlml-twitter-color-emoji-12.1.2/share/fonts: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/5n0jyah2y6vhn184j584lrb2gkckqlml-twitter-color-emoji-12.1.2/share/fonts/truetype: skipping, existing cache is valid: 1 fonts, 0 dirs
/nix/store/6105i8mfqzjkz0y1rhynb34vr9hqg5sl-source-code-pro-2.030: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/6105i8mfqzjkz0y1rhynb34vr9hqg5sl-source-code-pro-2.030/share: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/6105i8mfqzjkz0y1rhynb34vr9hqg5sl-source-code-pro-2.030/share/fonts: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/6105i8mfqzjkz0y1rhynb34vr9hqg5sl-source-code-pro-2.030/share/fonts/opentype: skipping, existing cache is valid: 14 fonts, 0 dirs
/nix/store/pmcag8y2y0jw65wcyjx7b2p9p12kbri3-gentium-5.000: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/pmcag8y2y0jw65wcyjx7b2p9p12kbri3-gentium-5.000/share: skipping, existing cache is valid: 0 fonts, 2 dirs
/nix/store/pmcag8y2y0jw65wcyjx7b2p9p12kbri3-gentium-5.000/share/doc: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/pmcag8y2y0jw65wcyjx7b2p9p12kbri3-gentium-5.000/share/doc/gentium-5.000: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/pmcag8y2y0jw65wcyjx7b2p9p12kbri3-gentium-5.000/share/doc/gentium-5.000/documentation: skipping, existing cache is valid: 0 fonts, 0 dirs
/nix/store/pmcag8y2y0jw65wcyjx7b2p9p12kbri3-gentium-5.000/share/fonts: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/pmcag8y2y0jw65wcyjx7b2p9p12kbri3-gentium-5.000/share/fonts/truetype: skipping, existing cache is valid: 2 fonts, 0 dirs
/nix/store/w3jxic614hn0wgdn315lmh9zlmk8ww7l-font-bh-lucidatypewriter-100dpi-1.0.3: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/w3jxic614hn0wgdn315lmh9zlmk8ww7l-font-bh-lucidatypewriter-100dpi-1.0.3/lib: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/w3jxic614hn0wgdn315lmh9zlmk8ww7l-font-bh-lucidatypewriter-100dpi-1.0.3/lib/X11: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/w3jxic614hn0wgdn315lmh9zlmk8ww7l-font-bh-lucidatypewriter-100dpi-1.0.3/lib/X11/fonts: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/w3jxic614hn0wgdn315lmh9zlmk8ww7l-font-bh-lucidatypewriter-100dpi-1.0.3/lib/X11/fonts/100dpi: skipping, existing cache is valid: 28 fonts, 0 dirs
/nix/store/48m0m8hvlw492kiq99rplmr7h81lfd4n-font-bh-lucidatypewriter-75dpi-1.0.3: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/48m0m8hvlw492kiq99rplmr7h81lfd4n-font-bh-lucidatypewriter-75dpi-1.0.3/lib: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/48m0m8hvlw492kiq99rplmr7h81lfd4n-font-bh-lucidatypewriter-75dpi-1.0.3/lib/X11: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/48m0m8hvlw492kiq99rplmr7h81lfd4n-font-bh-lucidatypewriter-75dpi-1.0.3/lib/X11/fonts: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/48m0m8hvlw492kiq99rplmr7h81lfd4n-font-bh-lucidatypewriter-75dpi-1.0.3/lib/X11/fonts/75dpi: skipping, existing cache is valid: 28 fonts, 0 dirs
/nix/store/0djwwc36p0q1xf5qbdd59kpza0s7v00q-dejavu-fonts-2.37: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/0djwwc36p0q1xf5qbdd59kpza0s7v00q-dejavu-fonts-2.37/share: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/0djwwc36p0q1xf5qbdd59kpza0s7v00q-dejavu-fonts-2.37/share/fonts: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/0djwwc36p0q1xf5qbdd59kpza0s7v00q-dejavu-fonts-2.37/share/fonts/truetype: skipping, existing cache is valid: 22 fonts, 0 dirs
/nix/store/y1hybm8h1kln0hg06c42m4g1wsblc0ig-freefont-ttf-20120503: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/y1hybm8h1kln0hg06c42m4g1wsblc0ig-freefont-ttf-20120503/share: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/y1hybm8h1kln0hg06c42m4g1wsblc0ig-freefont-ttf-20120503/share/fonts: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/y1hybm8h1kln0hg06c42m4g1wsblc0ig-freefont-ttf-20120503/share/fonts/truetype: skipping, existing cache is valid: 12 fonts, 0 dirs
/nix/store/dbn507rrsmgmdxwknhb3554nmkl0kvgi-gyre-fonts-2.005: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/dbn507rrsmgmdxwknhb3554nmkl0kvgi-gyre-fonts-2.005/share: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/dbn507rrsmgmdxwknhb3554nmkl0kvgi-gyre-fonts-2.005/share/fonts: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/dbn507rrsmgmdxwknhb3554nmkl0kvgi-gyre-fonts-2.005/share/fonts/truetype: skipping, existing cache is valid: 33 fonts, 0 dirs
/nix/store/pmd2fyy8yj73ab2p8gpcdhvdm5wrkn1a-liberation-fonts-2.00.4: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/pmd2fyy8yj73ab2p8gpcdhvdm5wrkn1a-liberation-fonts-2.00.4/share: skipping, existing cache is valid: 0 fonts, 2 dirs
/nix/store/pmd2fyy8yj73ab2p8gpcdhvdm5wrkn1a-liberation-fonts-2.00.4/share/doc: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/pmd2fyy8yj73ab2p8gpcdhvdm5wrkn1a-liberation-fonts-2.00.4/share/doc/liberation-fonts-2.00.4: skipping, existing cache is valid: 0 fonts, 0 dirs
/nix/store/pmd2fyy8yj73ab2p8gpcdhvdm5wrkn1a-liberation-fonts-2.00.4/share/fonts: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/pmd2fyy8yj73ab2p8gpcdhvdm5wrkn1a-liberation-fonts-2.00.4/share/fonts/truetype: skipping, existing cache is valid: 12 fonts, 0 dirs
/nix/store/lhzlkpkayzymbj2886s6x28ims9as18q-font-bh-100dpi-1.0.3: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/lhzlkpkayzymbj2886s6x28ims9as18q-font-bh-100dpi-1.0.3/lib: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/lhzlkpkayzymbj2886s6x28ims9as18q-font-bh-100dpi-1.0.3/lib/X11: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/lhzlkpkayzymbj2886s6x28ims9as18q-font-bh-100dpi-1.0.3/lib/X11/fonts: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/lhzlkpkayzymbj2886s6x28ims9as18q-font-bh-100dpi-1.0.3/lib/X11/fonts/100dpi: skipping, existing cache is valid: 112 fonts, 0 dirs
/nix/store/4ygy5zh80yd41xz17k509gn7qlssxmz4-font-misc-misc-1.1.2: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/4ygy5zh80yd41xz17k509gn7qlssxmz4-font-misc-misc-1.1.2/lib: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/4ygy5zh80yd41xz17k509gn7qlssxmz4-font-misc-misc-1.1.2/lib/X11: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/4ygy5zh80yd41xz17k509gn7qlssxmz4-font-misc-misc-1.1.2/lib/X11/fonts: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/4ygy5zh80yd41xz17k509gn7qlssxmz4-font-misc-misc-1.1.2/lib/X11/fonts/misc: skipping, existing cache is valid: 47 fonts, 0 dirs
/nix/store/cd7r7nf6gskfh6xhbnwdcr8xn68va471-font-cursor-misc-1.0.3: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/cd7r7nf6gskfh6xhbnwdcr8xn68va471-font-cursor-misc-1.0.3/lib: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/cd7r7nf6gskfh6xhbnwdcr8xn68va471-font-cursor-misc-1.0.3/lib/X11: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/cd7r7nf6gskfh6xhbnwdcr8xn68va471-font-cursor-misc-1.0.3/lib/X11/fonts: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/cd7r7nf6gskfh6xhbnwdcr8xn68va471-font-cursor-misc-1.0.3/lib/X11/fonts/misc: skipping, existing cache is valid: 1 fonts, 0 dirs
/nix/store/nyx1r5a0vnw0s84p8nh1mqcln89rm3rl-unifont-12.1.03: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/nyx1r5a0vnw0s84p8nh1mqcln89rm3rl-unifont-12.1.03/share: skipping, existing cache is valid: 0 fonts, 1 dirs
/nix/store/nyx1r5a0vnw0s84p8nh1mqcln89rm3rl-unifont-12.1.03/share/fonts: skipping, existing cache is valid: 1 fonts, 1 dirs
/nix/store/nyx1r5a0vnw0s84p8nh1mqcln89rm3rl-unifont-12.1.03/share/fonts/truetype: skipping, existing cache is valid: 1 fonts, 0 dirs
/var/cache/fontconfig: not cleaning non-existent cache directory
/nix/store/pycz25dmnp0w90jm5gy7cvg8j1d9nn5b-fc-cache: cleaning cache directory
fc-cache: succeeded
building '/nix/store/vn7mvbi0q11dg49fhhs6f84j9i16ba2m-fc-00-nixos-cache.conf.drv'...
building '/nix/store/ifz7677j9p9jq57xddngjmfg66gg4pa1-fc-00-nixos-cache.conf.drv'...
building '/nix/store/3w12gd4w756agayh2gh5ma8wy417br76-fonts.conf.drv'...
building '/nix/store/b8kkyxn1dpazwcg8j3208jznfn5snabv-pam-environment.drv'...
building '/nix/store/kxqz9jq29aj6navzhhrjihvpq6jbywhl-fontconfig-conf.drv'...
building '/nix/store/c8hqdjpl2vxams66ddyr2jgkvwqh4c8r-chfn.pam.drv'...
building '/nix/store/1fgdyqqb1l1a7xmh4hwafsmvdxbz6qmy-chpasswd.pam.drv'...
building '/nix/store/n7n0gbkl318qrnzga4f70bgick5cc2q0-chsh.pam.drv'...
building '/nix/store/h4czbqspkj84dx43zmj19dpx1kh7wrdf-cups.pam.drv'...
building '/nix/store/qik8msvql0c6bp9zmzn4xp8ggrgyp9bl-fontconfig-etc.drv'...
created 1 symlinks in user environment
building '/nix/store/6mksymf9nfrxrkn020g50qk0j3kh0jdj-ftp.pam.drv'...
building '/nix/store/sfzmic87nb0bprnfnf2cvqqjvlbdd2qx-groupadd.pam.drv'...
building '/nix/store/ix7w5l6pi5z9hdsj96s7amm6cryxvkw5-groupdel.pam.drv'...
building '/nix/store/73wqddhmsfhqaf8bggy69dxhag9cwdmw-groupmems.pam.drv'...
building '/nix/store/fh2k3rsn38qvjzzn474iyb54bza2qgjr-groupmod.pam.drv'...
building '/nix/store/dzbaaw4jdz1vqlldmlq411qj8b3xaplv-i3lock-color.pam.drv'...
building '/nix/store/arz3vcf69dx22h3l3f56qfdj0akp5zvl-i3lock.pam.drv'...
building '/nix/store/gxzrskq77l89af10w2qj6c99hisdgzrq-login.pam.drv'...
building '/nix/store/qbfk1jf76zb03drjxay6xscpqldwsmhj-passwd.pam.drv'...
building '/nix/store/07agik47pmhc4m1hch5ysv4jr7vj0n4y-polkit-1.pam.drv'...
building '/nix/store/9bxi1p65b28h3yypp555xa704733qbj0-reload-container.drv'...
building '/nix/store/lqflv0qz19mzv45msav2dcigf1ji2vj7-runuser-l.pam.drv'...
building '/nix/store/9dmc5r4mag0s6d59msdgml8lk68wrawz-runuser.pam.drv'...
building '/nix/store/giv2dav2hrl2dhgsrgw1bkiyc9l75680-screen.pam.drv'...
building '/nix/store/386asfy0lkd77758z49q2dibrimcaqdi-set-environment.drv'...
building '/nix/store/grjdgvy7l9pabh30f5zx4q6w2wvipxaq-smb-dummy.conf.drv'...
building '/nix/store/ks19j41q3qzyb2yc5901n0xpkrnmis10-etc-profile.drv'...
building '/nix/store/9nn5ig6h4v6fzf26yf7xj1rwxp9q3rjj-stage-2-init.sh.drv'...
building '/nix/store/x9xbfkgmdvpg5q9bd25raksvxv64pbfw-su.pam.drv'...
building '/nix/store/6jk460k6sxkibmn8nqxzcwsdphavp8jk-sudo.pam.drv'...
building '/nix/store/wxl4dpfz5rrkz1j3bkyl4z5yqqd8xbqc-system-path.drv'...
created 5292 symlinks in user environment
building '/nix/store/1dd8h4d3b5dsbqawk48sax8yn7shasn7-systemd-user.pam.drv'...
building '/nix/store/jcc1qbsm4pwjajhv8zx4rm3i71377041-dbus-1.drv'...
building '/nix/store/k7s05vjslam3w5h9n4w2db618hqn1l0h-udev-path.drv'...
created 424 symlinks in user environment
building '/nix/store/a6l0ipv0qw2kgv0aj0h2bi2f64jdl91s-unit-audit.service.drv'...
building '/nix/store/z881175bximl59hmlxwy4wmzl9dg0rzl-udev-rules.drv'...
Adding rules for package /nix/store/ydc84pvawm6s520q7pj1p3q7lg19k0bq-mdadm-4.1
Copying /nix/store/ydc84pvawm6s520q7pj1p3q7lg19k0bq-mdadm-4.1/lib/udev/rules.d/01-md-raid-creating.rules to /nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/01-md-raid-creating.rules
Copying /nix/store/ydc84pvawm6s520q7pj1p3q7lg19k0bq-mdadm-4.1/lib/udev/rules.d/63-md-raid-arrays.rules to /nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/63-md-raid-arrays.rules
Copying /nix/store/ydc84pvawm6s520q7pj1p3q7lg19k0bq-mdadm-4.1/lib/udev/rules.d/64-md-raid-assembly.rules to /nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/64-md-raid-assembly.rules
Copying /nix/store/ydc84pvawm6s520q7pj1p3q7lg19k0bq-mdadm-4.1/lib/udev/rules.d/69-md-clustered-confirm-device.rules to /nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/69-md-clustered-confirm-device.rules
Adding rules for package /nix/store/hy6zc7a2ghmhc1si88cbxcym26jn1y1g-ipv6-privacy-extensions.rules
Copying /nix/store/hy6zc7a2ghmhc1si88cbxcym26jn1y1g-ipv6-privacy-extensions.rules/etc/udev/rules.d/98-ipv6-privacy-extensions.rules to /nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/98-ipv6-privacy-extensions.rules
Adding rules for package /nix/store/xbilff0ykg4jnnifqw0yf3vaxhqilpvf-ipv6-privacy-extensions.rules
Copying /nix/store/xbilff0ykg4jnnifqw0yf3vaxhqilpvf-ipv6-privacy-extensions.rules/etc/udev/rules.d/99-ipv6-privacy-extensions.rules to /nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/99-ipv6-privacy-extensions.rules
Adding rules for package /nix/store/249j3wqr8yyghsa19dvflbwdf1b2gb0r-lvm2-2.03.01
Copying /nix/store/249j3wqr8yyghsa19dvflbwdf1b2gb0r-lvm2-2.03.01/lib/udev/rules.d/10-dm.rules to /nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/10-dm.rules
Copying /nix/store/249j3wqr8yyghsa19dvflbwdf1b2gb0r-lvm2-2.03.01/lib/udev/rules.d/11-dm-lvm.rules to /nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/11-dm-lvm.rules
Copying /nix/store/249j3wqr8yyghsa19dvflbwdf1b2gb0r-lvm2-2.03.01/lib/udev/rules.d/13-dm-disk.rules to /nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/13-dm-disk.rules
Copying /nix/store/249j3wqr8yyghsa19dvflbwdf1b2gb0r-lvm2-2.03.01/lib/udev/rules.d/95-dm-notify.rules to /nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/95-dm-notify.rules
Adding rules for package /nix/store/v63z0nhj53z1wr71siqd94w02hny2n6m-bcache-tools-1.0.7
Copying /nix/store/v63z0nhj53z1wr71siqd94w02hny2n6m-bcache-tools-1.0.7/lib/udev/rules.d/69-bcache.rules to /nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/69-bcache.rules
Adding rules for package /nix/store/5b0j5kaaka4rz0mqbx039likhcdlpnvc-udisks-2.8.4
Copying /nix/store/5b0j5kaaka4rz0mqbx039likhcdlpnvc-udisks-2.8.4/lib/udev/rules.d/80-udisks2.rules to /nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/80-udisks2.rules
Adding rules for package /nix/store/5qfk2f8r4nxb82bhgkp4j0mqfc6pd2dc-extra-udev-rules
Copying /nix/store/5qfk2f8r4nxb82bhgkp4j0mqfc6pd2dc-extra-udev-rules/etc/udev/rules.d/99-local.rules to /nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/99-local.rules
Adding rules for package /nix/store/4vqinnn4nvvbsnqbp1apqjf88mdl2fnn-extra-hwdb-file
substituteStream(): WARNING: pattern '"/sbin/modprobe' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/00-path.rules'
substituteStream(): WARNING: pattern '"/sbin/mdadm' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/00-path.rules'
substituteStream(): WARNING: pattern '"/sbin/blkid' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/00-path.rules'
substituteStream(): WARNING: pattern '"/bin/mount' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/00-path.rules'
substituteStream(): WARNING: pattern '/usr/bin/readlink' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/00-path.rules'
substituteStream(): WARNING: pattern '/usr/bin/basename' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/00-path.rules'
substituteStream(): WARNING: pattern '"/sbin/modprobe' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/01-md-raid-creating.rules'
substituteStream(): WARNING: pattern '"/sbin/mdadm' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/01-md-raid-creating.rules'
substituteStream(): WARNING: pattern '"/sbin/blkid' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/01-md-raid-creating.rules'
substituteStream(): WARNING: pattern '"/bin/mount' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/01-md-raid-creating.rules'
substituteStream(): WARNING: pattern '/usr/bin/readlink' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/01-md-raid-creating.rules'
substituteStream(): WARNING: pattern '/usr/bin/basename' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/01-md-raid-creating.rules'
substituteStream(): WARNING: pattern '"/sbin/modprobe' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/10-dm.rules'
substituteStream(): WARNING: pattern '"/sbin/mdadm' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/10-dm.rules'
substituteStream(): WARNING: pattern '"/sbin/blkid' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/10-dm.rules'
substituteStream(): WARNING: pattern '"/bin/mount' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/10-dm.rules'
substituteStream(): WARNING: pattern '/usr/bin/readlink' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/10-dm.rules'
substituteStream(): WARNING: pattern '/usr/bin/basename' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/10-dm.rules'
substituteStream(): WARNING: pattern '"/sbin/modprobe' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/11-dm-lvm.rules'
substituteStream(): WARNING: pattern '"/sbin/mdadm' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/11-dm-lvm.rules'
substituteStream(): WARNING: pattern '"/sbin/blkid' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/11-dm-lvm.rules'
substituteStream(): WARNING: pattern '"/bin/mount' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/11-dm-lvm.rules'
substituteStream(): WARNING: pattern '/usr/bin/readlink' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/11-dm-lvm.rules'
substituteStream(): WARNING: pattern '/usr/bin/basename' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/11-dm-lvm.rules'
substituteStream(): WARNING: pattern '"/sbin/modprobe' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/13-dm-disk.rules'
substituteStream(): WARNING: pattern '"/sbin/mdadm' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/13-dm-disk.rules'
substituteStream(): WARNING: pattern '"/sbin/blkid' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/13-dm-disk.rules'
substituteStream(): WARNING: pattern '"/bin/mount' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/13-dm-disk.rules'
substituteStream(): WARNING: pattern '/usr/bin/readlink' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/13-dm-disk.rules'
substituteStream(): WARNING: pattern '/usr/bin/basename' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/13-dm-disk.rules'
substituteStream(): WARNING: pattern '"/sbin/modprobe' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/63-md-raid-arrays.rules'
substituteStream(): WARNING: pattern '"/sbin/mdadm' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/63-md-raid-arrays.rules'
substituteStream(): WARNING: pattern '"/sbin/blkid' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/63-md-raid-arrays.rules'
substituteStream(): WARNING: pattern '"/bin/mount' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/63-md-raid-arrays.rules'
substituteStream(): WARNING: pattern '/usr/bin/basename' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/63-md-raid-arrays.rules'
substituteStream(): WARNING: pattern '"/sbin/modprobe' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/64-md-raid-assembly.rules'
substituteStream(): WARNING: pattern '"/sbin/mdadm' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/64-md-raid-assembly.rules'
substituteStream(): WARNING: pattern '"/sbin/blkid' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/64-md-raid-assembly.rules'
substituteStream(): WARNING: pattern '"/bin/mount' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/64-md-raid-assembly.rules'
substituteStream(): WARNING: pattern '/usr/bin/readlink' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/64-md-raid-assembly.rules'
substituteStream(): WARNING: pattern '/usr/bin/basename' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/64-md-raid-assembly.rules'
substituteStream(): WARNING: pattern '"/sbin/modprobe' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/69-bcache.rules'
substituteStream(): WARNING: pattern '"/sbin/mdadm' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/69-bcache.rules'
substituteStream(): WARNING: pattern '"/sbin/blkid' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/69-bcache.rules'
substituteStream(): WARNING: pattern '"/bin/mount' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/69-bcache.rules'
substituteStream(): WARNING: pattern '/usr/bin/readlink' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/69-bcache.rules'
substituteStream(): WARNING: pattern '/usr/bin/basename' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/69-bcache.rules'
substituteStream(): WARNING: pattern '"/sbin/modprobe' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/69-md-clustered-confirm-device.rules'
substituteStream(): WARNING: pattern '"/sbin/mdadm' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/69-md-clustered-confirm-device.rules'
substituteStream(): WARNING: pattern '"/sbin/blkid' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/69-md-clustered-confirm-device.rules'
substituteStream(): WARNING: pattern '"/bin/mount' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/69-md-clustered-confirm-device.rules'
substituteStream(): WARNING: pattern '/usr/bin/readlink' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/69-md-clustered-confirm-device.rules'
substituteStream(): WARNING: pattern '/usr/bin/basename' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/69-md-clustered-confirm-device.rules'
substituteStream(): WARNING: pattern '"/sbin/modprobe' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/80-udisks2.rules'
substituteStream(): WARNING: pattern '"/sbin/mdadm' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/80-udisks2.rules'
substituteStream(): WARNING: pattern '"/sbin/blkid' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/80-udisks2.rules'
substituteStream(): WARNING: pattern '"/bin/mount' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/80-udisks2.rules'
substituteStream(): WARNING: pattern '/usr/bin/readlink' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/80-udisks2.rules'
substituteStream(): WARNING: pattern '/usr/bin/basename' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/80-udisks2.rules'
substituteStream(): WARNING: pattern '"/sbin/modprobe' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/95-dm-notify.rules'
substituteStream(): WARNING: pattern '"/sbin/mdadm' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/95-dm-notify.rules'
substituteStream(): WARNING: pattern '"/sbin/blkid' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/95-dm-notify.rules'
substituteStream(): WARNING: pattern '"/bin/mount' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/95-dm-notify.rules'
substituteStream(): WARNING: pattern '/usr/bin/readlink' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/95-dm-notify.rules'
substituteStream(): WARNING: pattern '/usr/bin/basename' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/95-dm-notify.rules'
substituteStream(): WARNING: pattern '"/sbin/modprobe' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/98-ipv6-privacy-extensions.rules'
substituteStream(): WARNING: pattern '"/sbin/mdadm' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/98-ipv6-privacy-extensions.rules'
substituteStream(): WARNING: pattern '"/sbin/blkid' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/98-ipv6-privacy-extensions.rules'
substituteStream(): WARNING: pattern '"/bin/mount' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/98-ipv6-privacy-extensions.rules'
substituteStream(): WARNING: pattern '/usr/bin/readlink' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/98-ipv6-privacy-extensions.rules'
substituteStream(): WARNING: pattern '/usr/bin/basename' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/98-ipv6-privacy-extensions.rules'
substituteStream(): WARNING: pattern '"/sbin/modprobe' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/99-ipv6-privacy-extensions.rules'
substituteStream(): WARNING: pattern '"/sbin/mdadm' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/99-ipv6-privacy-extensions.rules'
substituteStream(): WARNING: pattern '"/sbin/blkid' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/99-ipv6-privacy-extensions.rules'
substituteStream(): WARNING: pattern '"/bin/mount' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/99-ipv6-privacy-extensions.rules'
substituteStream(): WARNING: pattern '/usr/bin/readlink' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/99-ipv6-privacy-extensions.rules'
substituteStream(): WARNING: pattern '/usr/bin/basename' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/99-ipv6-privacy-extensions.rules'
substituteStream(): WARNING: pattern '"/sbin/modprobe' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/99-local.rules'
substituteStream(): WARNING: pattern '"/sbin/mdadm' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/99-local.rules'
substituteStream(): WARNING: pattern '"/sbin/blkid' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/99-local.rules'
substituteStream(): WARNING: pattern '"/bin/mount' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/99-local.rules'
substituteStream(): WARNING: pattern '/usr/bin/readlink' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/99-local.rules'
substituteStream(): WARNING: pattern '/usr/bin/basename' doesn't match anything in file '/nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/99-local.rules'
Checking that all programs called by relative paths in udev rules exist in /nix/store/c6758qqsczz6gy54n2g4f70g11fj4k98-systemd-243/lib/udev... OK
Checking that all programs called by absolute paths in udev rules exist... OK
building '/nix/store/3jg7dbjrs7rjrrx16ydh5s4bb31fjw6v-unit-console-getty.service-disabled.drv'...
building '/nix/store/rcr6mxbvj79vk3n2m9z7lva82c0ml21k-unit-container-getty-.service.drv'...
building '/nix/store/n3qs75kmfbqp4rsg8v9xbbwlm5nf6x7h-unit-dbus.service.drv'...
building '/nix/store/rjhayvcjk3zvhrfm1s7jn0zsngppgf06-unit-dbus.service.drv'...
building '/nix/store/xvn65nhci0cczj199yvy2p44pd6155mq-unit-dbus.socket.drv'...
building '/nix/store/lfl3c8yafs7y6yfmzwi1xvkfqnk35zsq-unit-dhcpcd.service.drv'...
building '/nix/store/di91h67fhfdia6h0zh4gblxqvkhj6kj7-unit-firewall.service.drv'...
building '/nix/store/3n35rhbmzr0w86x7cs553cz8jac7f6cq-unit-fs.target.drv'...
building '/nix/store/p15kgb3qqd7blqxfn183ddd2wy43h3p3-unit-getty-.service.drv'...
building '/nix/store/xb93gl5gpnw3289rf4z3kxhr5kh3pk51-unit-graphical-session.target.drv'...
building '/nix/store/spra450w4aq6jwz7ngln47s8g751mbl6-unit-keys.target.drv'...
building '/nix/store/826blk1x3qpw9f2i5gi674rdnsgvv2bg-unit-local-fs.target.drv'...
building '/nix/store/zzvlp3sq6cy5pz364jr8w2rc9l5cn6l6-unit-multi-user.target.drv'...
building '/nix/store/ckn5ma0qwp6wgxs7jiyklhjxrwq6am4d-unit-network-interfaces.target.drv'...
building '/nix/store/n7k4h6s27sy2qwaj256z4czi08ixhaib-unit-network-online.target.drv'...
building '/nix/store/jnq3c4vms5jf8bnpgv2z1jhcndabj6qq-unit-nix-daemon.service.drv'...
building '/nix/store/zdk04yyix214cyl4qiifvrcrnydkx99r-unit-nix-daemon.socket.drv'...
building '/nix/store/48xnqdvawfx01577l863wlmbw0avb2p3-unit-nix-optimise.service.drv'...
building '/nix/store/42lxc5fdaf23pkzipyr13bk3hj78k8n8-unit-nscd.service.drv'...
building '/nix/store/8k7ry9ipjswfwmgl6wqvpi246bd7gf29-unit-polkit.service.drv'...
building '/nix/store/2z6ncczybdbmnzswv4pl2v0ncd5im9n1-unit-post-resume.target.drv'...
building '/nix/store/nppv2w5xmia8cy00viq71893aq796v8y-unit-qemu-guest-agent.service.drv'...
building '/nix/store/kkv65rdd0pm8icyzb2i86vir9czcby49-unit-remote-fs.target.drv'...
building '/nix/store/kcjxsa9k0j4f3m9a5ncss3czdvplyqn6-unit-resolvconf.service.drv'...
building '/nix/store/yf0l0h1v270j86zz1hqh386mdcxzj593-unit-save-hwclock.service.drv'...
building '/nix/store/s230qgzl868298laz717sgdvf587b906-unit-script-backdoor-start.drv'...
building '/nix/store/iri7y4aakww3d5gaw4sr7c45hndvzf7g-unit-script-container_-post-start.drv'...
building '/nix/store/18cjm33caqh7mjyldpy9ayqbna8v6xw6-unit-backdoor.service.drv'...
building '/nix/store/f9n9dbzh7fwmr9znms6l4r7f9d6ayqif-unit-script-container_-pre-start.drv'...
building '/nix/store/9b4c5dqh3rylr9wc2d7iq2nc8sjrj3jk-unit-script-container_-pre-stop.drv'...
building '/nix/store/p3c3fsp39qv2x5aljz44n2pamrrdakyh-unit-script-container_-start.drv'...
building '/nix/store/9rdgk458y357rgmymkz41bg8cfsbhg2m-unit-script-network-addresses-eth1-pre-stop.drv'...
building '/nix/store/jj2fnhphyqvsrsj1vmrk5y4z0y31n07j-unit-container-.service.drv'...
building '/nix/store/kcdh0yxk255xh7z8cziwz5k6dq5cr4rw-unit-script-network-addresses-eth1-start.drv'...
building '/nix/store/6nqvq10a5lxrklsq9p2z12knypzd0pvb-unit-script-network-link-eth1-start.drv'...
building '/nix/store/xapabikj034r2r9f24991fsnijiks206-unit-network-addresses-eth1.service.drv'...
building '/nix/store/idf60hnhsip305fd5m5ivxxwxdk5yly5-unit-network-link-eth1.service.drv'...
building '/nix/store/n9mf8jbazwxrzwq12z2mxjc3v8y7fqc0-unit-script-network-local-commands-start.drv'...
building '/nix/store/pg200ihjrll50ldiwgayi9y3kiiwzr1g-unit-script-network-setup-start.drv'...
building '/nix/store/aywfx6vmy9hcxik5085s9y1fk6pysb14-unit-network-local-commands.service.drv'...
building '/nix/store/p960xc0j5r9dbcn9i0hdwlzds6brszqr-unit-network-setup.service.drv'...
building '/nix/store/6xayqh74a3dbl7cj228d2xcc9jg182k1-unit-script-nix-gc-start.drv'...
building '/nix/store/k7wg8wbd58iidnw6xvk3gz931x2zdaxn-unit-script-nixos-activation-start.drv'...
building '/nix/store/k95xzkb8giy5hbhs574v140a5g7c2zvz-unit-nix-gc.service.drv'...
building '/nix/store/znhqh4nidb2zssabxfp4705lyyr625q2-unit-nixos-activation.service.drv'...
building '/nix/store/sj5c8haq9n1ga9kl24ffyv0dbsrjxr5f-unit-script-post-resume-start.drv'...
building '/nix/store/i4jj885hddxjfbhgd8bm5p3mvi86pbdn-unit-script-pre-sleep-start.drv'...
building '/nix/store/nvqs277jny2c65jvc42fx0ab9sk0myh9-unit-post-resume.service.drv'...
building '/nix/store/v99plrj6i9yx8fl5w7sfgwyalissbs1d-unit-pre-sleep.service.drv'...
building '/nix/store/fqgb9iqd7bmgap3033il7gdxhhwv2j97-unit-script-prepare-kexec-start.drv'...
building '/nix/store/41xsm5kgd38jg3dhn1z2338fll8bcjln-unit-serial-getty-.service.drv'...
building '/nix/store/d64wr7yqanc2914rky8yv7l92n5s1rd3-unit-prepare-kexec.service.drv'...
building '/nix/store/yl4b2imb1x83wmapipdqy2ja4hjgiglm-unit-serial-getty-hvc0.service-disabled.drv'...
building '/nix/store/pzqlyjfizp96qirbibg9jlhdqgbigi7b-unit-serial-getty-ttyS0.service-disabled.drv'...
building '/nix/store/03ynzn07z0qpc4ri7mrkyvphjnxhcr7b-unit-systemd-backlight-.service.drv'...
building '/nix/store/66dgy038ad7lbmy9km6cq3i0hy0h9zxl-unit-systemd-binfmt.service.drv'...
building '/nix/store/nds6gx068aas1py88401b7mzmh6bywi0-unit-systemd-fsck-.service.drv'...
building '/nix/store/4fcvag36dkblhj2pj5a79jr46p88l4py-unit-systemd-journal-flush.service.drv'...
building '/nix/store/72w1cs95w70wq7ji24ml2p1sqajkgc64-unit-systemd-journal-gatewayd.socket.drv'...
building '/nix/store/09r37yka3r1x8j1x83kgzm0rncp5kyzd-unit-systemd-journald.service.drv'...
building '/nix/store/hhm4v21z0gjralr6xj79289hrxikysb9-unit-systemd-logind.service.drv'...
building '/nix/store/sbyq1cyfgrxzzfv5rf6s84l9b4grj3md-unit-systemd-modules-load.service.drv'...
building '/nix/store/0nwb5xcpxjk14bz8f1a0kxx8ara0qvsr-unit-systemd-nspawn-.service.drv'...
building '/nix/store/5hj8mardrnss90mkjr6ndba28d5pqpsw-unit-systemd-random-seed.service.drv'...
building '/nix/store/6lwr8w4sjjgyp85il7x6pwdf8p2qqdbz-unit-systemd-remount-fs.service.drv'...
building '/nix/store/yd8q2ac3xw57ca8z7hr1ybwgqfgyjmva-unit-systemd-sysctl.service.drv'...
building '/nix/store/nrpqvavr37bwrz54jzgmabrx4xj4and1-unit-systemd-timedated.service.drv'...
building '/nix/store/kjkfr50yr23rzli7izlls2hj3cs93ka8-unit-systemd-udev-settle.service.drv'...
building '/nix/store/9l9ibwqb5p8ilp6gn86nzwdwb5id6wsy-unit-systemd-udevd.service.drv'...
building '/nix/store/s3yl6lc37jnnygn397az56d8v86b8v48-unit-systemd-update-utmp.service.drv'...
building '/nix/store/jqzyyr3lxqc0q83f0hdhb9rdwzdif94l-unit-systemd-user-sessions.service.drv'...
building '/nix/store/niv4q7hlyf1rxmil4ca20l9p2ibdncih-unit-user-.service.drv'...
building '/nix/store/x6x7dgp6n3fjwlq5i093s42fmpfz8q11-unit-user-runtime-dir-.service.drv'...
building '/nix/store/ghnfdfrfyyzm6s6rz52jq2qv6p61pyf7-user-units.drv'...
building '/nix/store/mjvn7iihfzgwr1yffyxzah21rbr6ikkf-useradd.drv'...
building '/nix/store/lgr149qg7grhh1gc7381rpq0cnpxkm9b-useradd.pam.drv'...
building '/nix/store/yg4phrmixb3qdgch10drlk0g81iz1b9z-userdel.pam.drv'...
building '/nix/store/c65xxyskm4am78cgrk01qk2qga1c8z75-usermod.pam.drv'...
building '/nix/store/zndpmb6m9ji7ga2w5jq1wzcxqvb49vwh-users-groups.json.drv'...
building '/nix/store/pbmsx4xfri0dfk4jlira11k361b5s1cm-vconsole.conf.drv'...
building '/nix/store/s71laaz77jpglmdp5b73bqksj72y8bni-vlock.pam.drv'...
building '/nix/store/bpizrxf9qnwyka0ymrf8x6h9kzi7gsw4-unit-systemd-vconsole-setup.service.drv'...
building '/nix/store/b885jx16vnc5zzzbcpnq5px6ij5d9cr5-xlock.pam.drv'...
building '/nix/store/qv9rnsqrjir4ddn0l9wwh4w61lqpxzrj-system-units.drv'...
building '/nix/store/218pby462givzidk65whihyj7cy23b3j-xscreensaver.pam.drv'...
building '/nix/store/8knj16sjh5a7a1brdd3273rwwbn50j5h-etc.drv'...
building '/nix/store/vxmx92dlnzzn86h89km4d4z050ds025f-nixos-system-machine-20.03.git.06590af.drv'...
building '/nix/store/asshh5mgh1kzyhp14f396az2fsl71zsq-closure-info.drv'...
building '/nix/store/jf8by6nran4m1cj0bl239zzcvw5c8mfv-run-nixos-vm.drv'...
building '/nix/store/x7zlahn9hcb046f75bz8vlss2fggrzwh-nixos-vm.drv'...
building '/nix/store/l37w9jp33hjr5ksxhz3cm6ch1b98y2w1-nixos-test-driver-fontconfig-default-fonts.drv'...
building '/nix/store/nfrpz5a080hfsbjck5mcfk98w38gngb2-vm-test-run-fontconfig-default-fonts.drv'...
starting VDE switch for network 1
running the VM test script
machine: must succeed: fc-match serif | grep '"Gentium Plus"'
machine: waiting for the VM to finish booting
machine: starting vm
machine# Formatting '/build/vm-state-machine/machine.qcow2', fmt=qcow2 size=536870912 cluster_size=65536 lazy_refcounts=off refcount_bits=16
machine: QEMU running (pid 6)
machine# cSeaBIOS (version rel-1.12.1-0-ga5cab58e9a3f-prebuilt.qemu.org)
machine#
machine#
machine# iPXE (http://ipxe.org) 00:03.0 C980 PCI2.10 PnP PMM+17F90FD0+17EF0FD0 C980

machine#
machine#
machine#
machine#
machine# iPXE (http://ipxe.org) 00:08.0 CA80 PCI2.10 PnP PMM 17F90FD0 17EF0FD0 CA80

machine#
machine#
machine# Booting from ROM...
[    0.000000] Linux version 4.19.81 (nixbld@localhost) (gcc version 8.3.0 (GCC)) #1-NixOS SMP Tue Oct 29 08:20:09 UTC 2019
machine# [    0.000000] Command line: console=ttyS0 panic=1 boot.panic_on_fail loglevel=7 net.ifnames=0 init=/nix/store/3lhfwkw3gnv1bbfbbjm84q4vbmaqidrr-nixos-system-machine-20.03.git.06590af/init regInfo=/nix/store/c52hn0wg21mavqchs46afmiqzd6dcrks-closure-info/registration console=ttyS0
machine# [    0.000000] x86/fpu: x87 FPU will use FXSAVE
machine# [    0.000000] BIOS-provided physical RAM map:
machine# [    0.000000] BIOS-e820: [mem 0x0000000000000000-0x000000000009fbff] usable
machine# [    0.000000] BIOS-e820: [mem 0x000000000009fc00-0x000000000009ffff] reserved
machine# [    0.000000] BIOS-e820: [mem 0x00000000000f0000-0x00000000000fffff] reserved
machine# [    0.000000] BIOS-e820: [mem 0x0000000000100000-0x0000000017fdbfff] usable
machine# [    0.000000] BIOS-e820: [mem 0x0000000017fdc000-0x0000000017ffffff] reserved
machine# [    0.000000] BIOS-e820: [mem 0x00000000feffc000-0x00000000feffffff] reserved
machine# [    0.000000] BIOS-e820: [mem 0x00000000fffc0000-0x00000000ffffffff] reserved
machine# [    0.000000] NX (Execute Disable) protection: active
machine# [    0.000000] SMBIOS 2.8 present.
machine# [    0.000000] DMI: QEMU Standard PC (i440FX + PIIX, 1996), BIOS rel-1.12.1-0-ga5cab58e9a3f-prebuilt.qemu.org 04/01/2014
machine# [    0.000000] Hypervisor detected: KVM
machine# [    0.000000] kvm-clock: Using msrs 4b564d01 and 4b564d00
machine# [    0.000000] kvm-clock: cpu 0, msr 1075e001, primary cpu clock
machine# [    0.000000] kvm-clock: using sched offset of 641999541 cycles
machine# [    0.000001] clocksource: kvm-clock: mask: 0xffffffffffffffff max_cycles: 0x1cd42e4dffb, max_idle_ns: 881590591483 ns
machine# [    0.000003] tsc: Detected 2808.000 MHz processor
machine# [    0.001394] last_pfn = 0x17fdc max_arch_pfn = 0x400000000
machine# [    0.001462] x86/PAT: Configuration [0-7]: WB  WC  UC- UC  WB  WC  UC- UC
machine# [    0.005167] found SMP MP-table at [mem 0x000f5ab0-0x000f5abf]
machine# [    0.005229] Scanning 1 areas for low memory corruption
machine# [    0.005422] RAMDISK: [mem 0x1763e000-0x17fcffff]
machine# [    0.005438] ACPI: Early table checksum verification disabled
machine# [    0.005482] ACPI: RSDP 0x00000000000F58D0 000014 (v00 BOCHS )
machine# [    0.005485] ACPI: RSDT 0x0000000017FE156F 000030 (v01 BOCHS  BXPCRSDT 00000001 BXPC 00000001)
machine# [    0.005488] ACPI: FACP 0x0000000017FE144B 000074 (v01 BOCHS  BXPCFACP 00000001 BXPC 00000001)
machine# [    0.005492] ACPI: DSDT 0x0000000017FE0040 00140B (v01 BOCHS  BXPCDSDT 00000001 BXPC 00000001)
machine# [    0.005494] ACPI: FACS 0x0000000017FE0000 000040
machine# [    0.005496] ACPI: APIC 0x0000000017FE14BF 000078 (v01 BOCHS  BXPCAPIC 00000001 BXPC 00000001)
machine# [    0.005498] ACPI: HPET 0x0000000017FE1537 000038 (v01 BOCHS  BXPCHPET 00000001 BXPC 00000001)
machine# [    0.005857] No NUMA configuration found
machine# [    0.005858] Faking a node at [mem 0x0000000000000000-0x0000000017fdbfff]
machine# [    0.005860] NODE_DATA(0) allocated [mem 0x17fd8000-0x17fdbfff]
machine# [    0.005870] Zone ranges:
machine# [    0.005871]   DMA      [mem 0x0000000000001000-0x0000000000ffffff]
machine# [    0.005872]   DMA32    [mem 0x0000000001000000-0x0000000017fdbfff]
machine# [    0.005873]   Normal   empty
machine# [    0.005874] Movable zone start for each node
machine# [    0.005875] Early memory node ranges
machine# [    0.005876]   node   0: [mem 0x0000000000001000-0x000000000009efff]
machine# [    0.005876]   node   0: [mem 0x0000000000100000-0x0000000017fdbfff]
machine# [    0.006005] Reserved but unavailable: 98 pages
machine# [    0.006006] Initmem setup node 0 [mem 0x0000000000001000-0x0000000017fdbfff]
machine# [    0.008440] ACPI: PM-Timer IO Port: 0x608
machine# [    0.008448] ACPI: LAPIC_NMI (acpi_id[0xff] dfl dfl lint[0x1])
machine# [    0.008483] IOAPIC[0]: apic_id 0, version 17, address 0xfec00000, GSI 0-23
machine# [    0.008484] ACPI: INT_SRC_OVR (bus 0 bus_irq 0 global_irq 2 dfl dfl)
machine# [    0.008485] ACPI: INT_SRC_OVR (bus 0 bus_irq 5 global_irq 5 high level)
machine# [    0.008486] ACPI: INT_SRC_OVR (bus 0 bus_irq 9 global_irq 9 high level)
machine# [    0.008487] ACPI: INT_SRC_OVR (bus 0 bus_irq 10 global_irq 10 high level)
machine# [    0.008488] ACPI: INT_SRC_OVR (bus 0 bus_irq 11 global_irq 11 high level)
machine# [    0.008491] Using ACPI (MADT) for SMP configuration information
machine# [    0.008492] ACPI: HPET id: 0x8086a201 base: 0xfed00000
machine# [    0.008498] smpboot: Allowing 1 CPUs, 0 hotplug CPUs
machine# [    0.008511] PM: Registered nosave memory: [mem 0x00000000-0x00000fff]
machine# [    0.008512] PM: Registered nosave memory: [mem 0x0009f000-0x0009ffff]
machine# [    0.008513] PM: Registered nosave memory: [mem 0x000a0000-0x000effff]
machine# [    0.008513] PM: Registered nosave memory: [mem 0x000f0000-0x000fffff]
machine# [    0.008515] [mem 0x18000000-0xfeffbfff] available for PCI devices
machine# [    0.008515] Booting paravirtualized kernel on KVM
machine# [    0.008517] clocksource: refined-jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1910969940391419 ns
machine# [    0.074837] random: get_random_bytes called from start_kernel+0x93/0x4ca with crng_init=0
machine# [    0.074848] setup_percpu: NR_CPUS:384 nr_cpumask_bits:384 nr_cpu_ids:1 nr_node_ids:1
machine# [    0.075025] percpu: Embedded 44 pages/cpu s142424 r8192 d29608 u2097152
machine# [    0.075046] KVM setup async PF for cpu 0
machine# [    0.075051] kvm-stealtime: cpu 0, msr 16c16180
machine# [    0.075055] Built 1 zonelists, mobility grouping on.  Total pages: 96613
machine# [    0.075056] Policy zone: DMA32
machine# [    0.075057] Kernel command line: console=ttyS0 panic=1 boot.panic_on_fail loglevel=7 net.ifnames=0 init=/nix/store/3lhfwkw3gnv1bbfbbjm84q4vbmaqidrr-nixos-system-machine-20.03.git.06590af/init regInfo=/nix/store/c52hn0wg21mavqchs46afmiqzd6dcrks-closure-info/registration console=ttyS0
machine# [    0.075931] Memory: 354080K/392680K available (10252K kernel code, 1140K rwdata, 1904K rodata, 1444K init, 768K bss, 38600K reserved, 0K cma-reserved)
machine# [    0.076080] SLUB: HWalign=64, Order=0-3, MinObjects=0, CPUs=1, Nodes=1
machine# [    0.076084] Kernel/User page tables isolation: enabled
machine# [    0.076111] ftrace: allocating 28580 entries in 112 pages
machine# [    0.084322] rcu: Hierarchical RCU implementation.
machine# [    0.084323] rcu:    RCU event tracing is enabled.
machine# [    0.084324] rcu:    RCU restricting CPUs from NR_CPUS=384 to nr_cpu_ids=1.
machine# [    0.084325] rcu: Adjusting geometry for rcu_fanout_leaf=16, nr_cpu_ids=1
machine# [    0.086036] NR_IRQS: 24832, nr_irqs: 256, preallocated irqs: 16
machine# [    0.093288] Console: colour VGA+ 80x25
machine# [    0.197386] console [ttyS0] enabled
machine# [    0.198103] ACPI: Core revision 20180810
machine# [    0.199195] clocksource: hpet: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 19112604467 ns
machine# [    0.201052] APIC: Switch to symmetric I/O mode setup
machine# [    0.202433] x2apic enabled
machine# [    0.203227] Switched APIC routing to physical x2apic.
machine# [    0.205874] ..TIMER: vector=0x30 apic1=0 pin1=2 apic2=-1 pin2=-1
machine# [    0.207022] clocksource: tsc-early: mask: 0xffffffffffffffff max_cycles: 0x2879c5f06f2, max_idle_ns: 440795220049 ns
machine# [    0.208906] Calibrating delay loop (skipped) preset value.. 5616.00 BogoMIPS (lpj=2808000)
machine# [    0.209887] pid_max: default: 32768 minimum: 301
machine# [    0.210913] Security Framework initialized
machine# [    0.211594] Yama: becoming mindful.
machine# [    0.211913] AppArmor: AppArmor initialized
machine# [    0.212957] Dentry cache hash table entries: 65536 (order: 7, 524288 bytes)
machine# [    0.213951] Inode-cache hash table entries: 32768 (order: 6, 262144 bytes)
machine# [    0.214892] Mount-cache hash table entries: 1024 (order: 1, 8192 bytes)
machine# [    0.215889] Mountpoint-cache hash table entries: 1024 (order: 1, 8192 bytes)
machine# [    0.217338] Last level iTLB entries: 4KB 0, 2MB 0, 4MB 0
machine# [    0.217887] Last level dTLB entries: 4KB 0, 2MB 0, 4MB 0, 1GB 0
machine# [    0.218887] Spectre V1 : Mitigation: usercopy/swapgs barriers and __user pointer sanitization
machine# [    0.219887] Spectre V2 : Mitigation: Full generic retpoline
machine# [    0.220793] Spectre V2 : Spectre v2 / SpectreRSB mitigation: Filling RSB on context switch
machine# [    0.220887] Speculative Store Bypass: Vulnerable
machine# [    0.221932] MDS: Vulnerable: Clear CPU buffers attempted, no microcode
machine# [    0.228419] Freeing SMP alternatives memory: 28K
machine# [    0.332536] smpboot: CPU0: Intel Common KVM processor (family: 0xf, model: 0x6, stepping: 0x1)
machine# [    0.333909] Performance Events: unsupported Netburst CPU model 6 no PMU driver, software events only.
machine# [    0.334956] rcu: Hierarchical SRCU implementation.
machine# [    0.336238] smp: Bringing up secondary CPUs ...
machine# [    0.336887] smp: Brought up 1 node, 1 CPU
machine# [    0.337888] smpboot: Max logical packages: 1
machine# [    0.338888] smpboot: Total of 1 processors activated (5616.00 BogoMIPS)
machine# [    0.341001] devtmpfs: initialized
machine# [    0.341697] x86/mm: Memory block size: 128MB
machine# [    0.342117] clocksource: jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1911260446275000 ns
machine# [    0.342910] futex hash table entries: 256 (order: 2, 16384 bytes)
machine# [    0.343913] pinctrl core: initialized pinctrl subsystem
machine# [    0.345101] NET: Registered protocol family 16
machine# [    0.345959] audit: initializing netlink subsys (disabled)
machine# [    0.347017] cpuidle: using governor menu
machine# [    0.347922] ACPI: bus type PCI registered
machine# [    0.348887] acpiphp: ACPI Hot Plug PCI Controller Driver version: 0.5
machine# [    0.349890] audit: type=2000 audit(1572389024.559:1): state=initialized audit_enabled=0 res=1
machine# [    0.351999] PCI: Using configuration type 1 for base access
machine# [    0.353426] HugeTLB registered 2.00 MiB page size, pre-allocated 0 pages
machine# [    0.354075] ACPI: Added _OSI(Module Device)
machine# [    0.354888] ACPI: Added _OSI(Processor Device)
machine# [    0.355886] ACPI: Added _OSI(3.0 _SCP Extensions)
machine# [    0.356887] ACPI: Added _OSI(Processor Aggregator Device)
machine# [    0.357910] ACPI: Added _OSI(Linux-Dell-Video)
machine# [    0.358892] ACPI: Added _OSI(Linux-Lenovo-NV-HDMI-Audio)
machine# [    0.360309] ACPI: 1 ACPI AML tables successfully acquired and loaded
machine# [    0.362981] ACPI: Interpreter enabled
machine# [    0.363714] ACPI: (supports S0 S3 S4 S5)
machine# [    0.363888] ACPI: Using IOAPIC for interrupt routing
machine# [    0.364898] PCI: Using host bridge windows from ACPI; if necessary, use "pci=nocrs" and report a bug
machine# [    0.365972] ACPI: Enabled 2 GPEs in block 00 to 0F
machine# [    0.368370] ACPI: PCI Root Bridge [PCI0] (domain 0000 [bus 00-ff])
machine# [    0.368915] acpi PNP0A03:00: _OSC: OS supports [ASPM ClockPM Segments MSI]
machine# [    0.369891] acpi PNP0A03:00: _OSC failed (AE_NOT_FOUND); disabling ASPM
machine# [    0.370899] acpi PNP0A03:00: fail to add MMCONFIG information, can't access extended PCI configuration space under this bridge.
machine# [    0.372070] acpiphp: Slot [3] registered
machine# [    0.372929] acpiphp: Slot [4] registered
machine# [    0.373929] acpiphp: Slot [5] registered
machine# [    0.374953] acpiphp: Slot [6] registered
machine# [    0.375979] acpiphp: Slot [7] registered
machine# [    0.376808] acpiphp: Slot [8] registered
machine# [    0.376928] acpiphp: Slot [9] registered
machine# [    0.377995] acpiphp: Slot [10] registered
machine# [    0.378964] acpiphp: Slot [11] registered
machine# [    0.379949] acpiphp: Slot [12] registered
machine# [    0.380947] acpiphp: Slot [13] registered
machine# [    0.381945] acpiphp: Slot [14] registered
machine# [    0.382907] acpiphp: Slot [15] registered
machine# [    0.383786] acpiphp: Slot [16] registered
machine# [    0.383962] acpiphp: Slot [17] registered
machine# [    0.384973] acpiphp: Slot [18] registered
machine# [    0.385994] acpiphp: Slot [19] registered
machine# [    0.386945] acpiphp: Slot [20] registered
machine# [    0.387948] acpiphp: Slot [21] registered
machine# [    0.388931] acpiphp: Slot [22] registered
machine# [    0.389958] acpiphp: Slot [23] registered
machine# [    0.390955] acpiphp: Slot [24] registered
machine# [    0.391776] acpiphp: Slot [25] registered
machine# [    0.391951] acpiphp: Slot [26] registered
machine# [    0.392959] acpiphp: Slot [27] registered
machine# [    0.393920] acpiphp: Slot [28] registered
machine# [    0.394916] acpiphp: Slot [29] registered
machine# [    0.395625] acpiphp: Slot [30] registered
machine# [    0.395938] acpiphp: Slot [31] registered
machine# [    0.396898] PCI host bridge to bus 0000:00
machine# [    0.397615] pci_bus 0000:00: root bus resource [io  0x0000-0x0cf7 window]
machine# [    0.397887] pci_bus 0000:00: root bus resource [io  0x0d00-0xffff window]
machine# [    0.398887] pci_bus 0000:00: root bus resource [mem 0x000a0000-0x000bffff window]
machine# [    0.399887] pci_bus 0000:00: root bus resource [mem 0x18000000-0xfebfffff window]
machine# [    0.400887] pci_bus 0000:00: root bus resource [mem 0x100000000-0x17fffffff window]
machine# [    0.401900] pci_bus 0000:00: root bus resource [bus 00-ff]
machine# [    0.409201] pci 0000:00:01.1: legacy IDE quirk: reg 0x10: [io  0x01f0-0x01f7]
machine# [    0.409888] pci 0000:00:01.1: legacy IDE quirk: reg 0x14: [io  0x03f6]
machine# [    0.410888] pci 0000:00:01.1: legacy IDE quirk: reg 0x18: [io  0x0170-0x0177]
machine# [    0.411888] pci 0000:00:01.1: legacy IDE quirk: reg 0x1c: [io  0x0376]
machine# [    0.419363] pci 0000:00:01.3: quirk: [io  0x0600-0x063f] claimed by PIIX4 ACPI
machine# [    0.419900] pci 0000:00:01.3: quirk: [io  0x0700-0x070f] claimed by PIIX4 SMB
machine# [    0.522733] ACPI: PCI Interrupt Link [LNKA] (IRQs 5 *10 11)
machine# [    0.523976] ACPI: PCI Interrupt Link [LNKB] (IRQs 5 *10 11)
machine# [    0.525070] ACPI: PCI Interrupt Link [LNKC] (IRQs 5 10 *11)
machine# [    0.526016] ACPI: PCI Interrupt Link [LNKD] (IRQs 5 10 *11)
machine# [    0.526962] ACPI: PCI Interrupt Link [LNKS] (IRQs *9)
machine# [    0.528107] pci 0000:00:02.0: vgaarb: setting as boot VGA device
machine# [    0.528885] pci 0000:00:02.0: vgaarb: VGA device added: decodes=io+mem,owns=io+mem,locks=none
machine# [    0.528889] pci 0000:00:02.0: vgaarb: bridge control possible
machine# [    0.529887] vgaarb: loaded
machine# [    0.530607] PCI: Using ACPI for IRQ routing
machine# [    0.531284] NetLabel: Initializing
machine# [    0.531887] NetLabel:  domain hash size = 128
machine# [    0.532888] NetLabel:  protocols = UNLABELED CIPSOv4 CALIPSO
machine# [    0.533894] NetLabel:  unlabeled traffic allowed by default
machine# [    0.535035] HPET: 3 timers in total, 0 timers will be used for per-cpu timer
machine# [    0.535905] hpet0: at MMIO 0xfed00000, IRQs 2, 8, 0
machine# [    0.536887] hpet0: 3 comparators, 64-bit 100.000000 MHz counter
machine# [    0.540925] clocksource: Switched to clocksource kvm-clock
machine# [    0.547643] VFS: Disk quotas dquot_6.6.0
machine# [    0.548315] VFS: Dquot-cache hash table entries: 512 (order 0, 4096 bytes)
machine# [    0.549524] AppArmor: AppArmor Filesystem Enabled
machine# [    0.550419] pnp: PnP ACPI init
machine# [    0.551272] pnp: PnP ACPI: found 6 devices
machine# [    0.557345] clocksource: acpi_pm: mask: 0xffffff max_cycles: 0xffffff, max_idle_ns: 2085701024 ns
machine# [    0.558760] NET: Registered protocol family 2
machine# [    0.559978] tcp_listen_portaddr_hash hash table entries: 256 (order: 0, 4096 bytes)
machine# [    0.561544] TCP established hash table entries: 4096 (order: 3, 32768 bytes)
machine# [    0.562675] TCP bind hash table entries: 4096 (order: 4, 65536 bytes)
machine# [    0.563719] TCP: Hash tables configured (established 4096 bind 4096)
machine# [    0.564792] UDP hash table entries: 256 (order: 1, 8192 bytes)
machine# [    0.565750] UDP-Lite hash table entries: 256 (order: 1, 8192 bytes)
machine# [    0.566782] NET: Registered protocol family 1
machine# [    0.567550] pci 0000:00:01.0: PIIX3: Enabling Passive Release
machine# [    0.568596] pci 0000:00:00.0: Limiting direct PCI/PCI transfers
machine# [    0.569679] pci 0000:00:01.0: Activating ISA DMA hang workarounds
machine# [    0.582795] PCI Interrupt Link [LNKD] enabled at IRQ 11
machine# [    0.595674] pci 0000:00:01.2: quirk_usb_early_handoff+0x0/0x6c3 took 24400 usecs
machine# [    0.597042] pci 0000:00:02.0: Video device with shadowed ROM at [mem 0x000c0000-0x000dffff]
machine# [    0.598545] Trying to unpack rootfs image as initramfs...
machine# [    0.699236] Freeing initrd memory: 9800K
machine# [    0.699894] clocksource: tsc: mask: 0xffffffffffffffff max_cycles: 0x2879c5f06f2, max_idle_ns: 440795220049 ns
machine# [    0.701827] Scanning for low memory corruption every 60 seconds
machine# [    0.703183] Initialise system trusted keyrings
machine# [    0.703934] workingset: timestamp_bits=40 max_order=17 bucket_order=0
machine# [    0.705717] zbud: loaded
machine# [    0.706572] Key type asymmetric registered
machine# [    0.707316] Asymmetric key parser 'x509' registered
machine# [    0.708135] Block layer SCSI generic (bsg) driver version 0.4 loaded (major 250)
machine# [    0.709316] io scheduler noop registered
machine# [    0.709936] io scheduler deadline registered
machine# [    0.710755] io scheduler cfq registered (default)
machine# [    0.711554] io scheduler mq-deadline registered
machine# [    0.712429] io scheduler kyber registered
machine# [    0.713365] Serial: 8250/16550 driver, 4 ports, IRQ sharing enabled
machine# [    0.737806] 00:05: ttyS0 at I/O 0x3f8 (irq = 4, base_baud = 115200) is a 16550A
machine# [    0.740890] brd: module loaded
machine# [    0.741862] mce: Using 10 MCE banks
machine# [    0.742487] sched_clock: Marking stable (624723493, 117715592)->(768730120, -26291035)
machine# [    0.744022] registered taskstats version 1
machine# [    0.744651] Loading compiled-in X.509 certificates
machine# [    0.745569] zswap: loaded using pool lzo/zbud
machine# [    0.746493] AppArmor: AppArmor sha1 policy hashing enabled
machine# [    0.749579] Freeing unused kernel image memory: 1444K
machine# [    0.751952] Write protecting the kernel read-only data: 14336k
machine# [    0.753209] Freeing unused kernel image memory: 2012K
machine# [    0.754165] Freeing unused kernel image memory: 144K
machine# [    0.755126] Run /init as init process
machine#
machine# <<< NixOS Stage 1 >>>
machine#
machine# loading module virtio_balloon...
machine# loading module virtio_console...
machine# loading module virtio_rng...
machine# loading module dm_mod...
machine# [    0.793246] device-mapper: ioctl: 4.39.0-ioctl (2018-04-03) initialised: dm-devel@redhat.com
machine# running udev...
machine# [    0.799564] systemd-udevd[90]: Starting version 243
machine# [    0.801323] systemd-udevd[91]: Network interface NamePolicy= disabled on kernel command line, ignoring.
machine# [    0.803451] systemd-udevd[91]: /nix/store/r4yd3ikva27vbx6ias1zyl1kbw8733v8-udev-rules/11-dm-lvm.rules:40 Invalid value for OPTIONS key, ignoring: 'event_timeout=180'
machine# [    0.808919] systemd-udevd[91]: /nix/store/r4yd3ikva27vbx6ias1zyl1kbw8733v8-udev-rules/11-dm-lvm.rules:40 The line takes no effect, ignoring.
machine# [    0.847038] rtc_cmos 00:00: RTC can wake from S4
machine# [    0.852262] rtc_cmos 00:00: registered as rtc0
machine# [    0.855916] i8042: PNP: PS/2 Controller [PNP0303:KBD,PNP0f13:MOU] at 0x60,0x64 irq 1,12
machine# [    0.861404] rtc_cmos 00:00: alarms up to one day, y3k, 114 bytes nvram, hpet irqs
machine# [    0.877837] serio: i8042 KBD port at 0x60,0x64 irq 1
machine# [    0.888837] serio: i8042 AUX port at 0x60,0x64 irq 12
machine# [    0.920358] PCI Interrupt Link [LNKC] enabled at IRQ 10
machine# [    0.921437] SCSI subsystem initialized
machine# [    0.926641] ACPI: bus type USB registered
machine# [    0.932025] usbcore: registered new interface driver usbfs
machine# [    0.933185] usbcore: registered new interface driver hub
machine# [    0.942062] usbcore: registered new device driver usb
machine# [    0.957360] ehci_hcd: USB 2.0 'Enhanced' Host Controller (EHCI) Driver
machine# [    0.972381] uhci_hcd: USB Universal Host Controller Interface driver
machine# [    0.986934] scsi host0: ata_piix
machine# [    0.992017] scsi host1: ata_piix
machine# [    0.992711] ata1: PATA max MWDMA2 cmd 0x1f0 ctl 0x3f6 bmdma 0xc1c0 irq 14
machine# [    0.994190] ata2: PATA max MWDMA2 cmd 0x170 ctl 0x376 bmdma 0xc1c8 irq 15
machine# [    1.009763] uhci_hcd 0000:00:01.2: UHCI Host Controller
machine# [    1.010662] uhci_hcd 0000:00:01.2: new USB bus registered, assigned bus number 1
machine# [    1.012965] random: fast init done
machine# [    1.014956] random: crng init done
machine# [    1.021973] uhci_hcd 0000:00:01.2: detected 2 ports
machine# [    1.022978] uhci_hcd 0000:00:01.2: irq 11, io base 0x0000c0c0
machine# [    1.027093] usb usb1: New USB device found, idVendor=1d6b, idProduct=0001, bcdDevice= 4.19
machine# [    1.028537] usb usb1: New USB device strings: Mfr=3, Product=2, SerialNumber=1
machine# [    1.029743] usb usb1: Product: UHCI Host Controller
machine# [    1.030572] usb usb1: Manufacturer: Linux 4.19.81 uhci_hcd
machine# [    1.031527] usb usb1: SerialNumber: 0000:00:01.2
machine# [    1.044131] hub 1-0:1.0: USB hub found
machine# [    1.046008] hub 1-0:1.0: 2 ports detected
machine# [    1.047165] PCI Interrupt Link [LNKA] enabled at IRQ 10
machine# [    1.079813] PCI Interrupt Link [LNKB] enabled at IRQ 11
machine# [    1.148944] ata2.00: ATAPI: QEMU DVD-ROM, 2.5+, max UDMA/100
machine# [    1.151459] scsi 1:0:0:0: CD-ROM            QEMU     QEMU DVD-ROM     2.5+ PQ: 0 ANSI: 5
machine# [    1.284711] input: AT Translated Set 2 keyboard as /devices/platform/i8042/serio0/input/input0
machine# [    1.313878] 9pnet: Installing 9P2000 support
machine# [    1.325262] virtio_blk virtio8: [vda] 1048576 512-byte logical blocks (537 MB/512 MiB)
machine# [    1.335512] sr 1:0:0:0: [sr0] scsi3-mmc drive: 4x/4x cd/rw xa/form2 tray
machine# [    1.336693] cdrom: Uniform CD-ROM driver Revision: 3.20
machine# [    1.367047] usb 1-1: new full-speed USB device number 2 using uhci_hcd
machine# [    1.537220] usb 1-1: New USB device found, idVendor=0627, idProduct=0001, bcdDevice= 0.00
machine# [    1.538789] usb 1-1: New USB device strings: Mfr=1, Product=3, SerialNumber=10
machine# [    1.540089] usb 1-1: Product: QEMU USB Tablet
machine# [    1.540915] usb 1-1: Manufacturer: QEMU
machine# [    1.541790] usb 1-1: SerialNumber: 28754-0000:00:01.2-1
machine# kbd_mode: KDSKBMODE: Inappropriate ioctl for device
machine# %G[    1.556277] hidraw: raw HID events driver (C) Jiri Kosina
machine# starting device mapper and LVM...
machine# [    1.567071] usbcore: registered new interface driver usbhid
machine# [    1.568132] usbhid: USB HID core driver
machine# [    1.571038] input: QEMU QEMU USB Tablet as /devices/pci0000:00/0000:00:01.2/usb1/1-1/1-1:1.0/0003:0627:0001.0001/input/input2
machine# [    1.575050] hid-generic 0003:0627:0001.0001: input,hidraw0: USB HID v0.01 Mouse [QEMU QEMU USB Tablet] on usb-0000:00:01.2-1/input0
machine# [    1.582345] clocksource: Switched to clocksource acpi_pm
machine# mke2fs 1.45.4 (23-Sep-2019)
machine# Creating filesystem with 131072 4k blocks and 32768 inodes
machine# Filesystem UUID: 50caf90b-fae2-4fe5-a3a6-e1d10f5c9b92
machine# Superblock backups stored on blocks:
machine#        32768, 98304
machine#
machine# Allocating group tables: done
machine# Writing inode tables: done
machine# Creating journal (4096 blocks): done
machine# Writing superblocks and filesystem accounting information: done
machine#
machine# checking /dev/vda...
machine# fsck (busybox 1.30.1)
machine# [fsck.ext4 (1) -- /mnt-root/] fsck.ext4 -a /dev/vda
machine# /dev/vda: clean, 11/32768 files, 6353/131072 blocks
machine# mounting /dev/vda on /...
machine# [    1.861402] EXT4-fs (vda): mounted filesystem with ordered data mode. Opts: (null)
machine# mounting store on /nix/.ro-store...
machine# [    1.878640] FS-Cache: Loaded
machine# [    1.885118] 9p: Installing v9fs 9p2000 file system support
machine# [    1.887343] FS-Cache: Netfs '9p' registered for caching
machine# mounting tmpfs on /nix/.rw-store...
machine# mounting shared on /tmp/shared...
machine# mounting xchg on /tmp/xchg...
machine# mounting overlay filesystem on /nix/store...
machine#
machine# <<< NixOS Stage 2 >>>
machine#
machine# [    2.119608] EXT4-fs (vda): re-mounted. Opts: (null)
machine# [    2.121562] booting system configuration /nix/store/3lhfwkw3gnv1bbfbbjm84q4vbmaqidrr-nixos-system-machine-20.03.git.06590af
machine# running activation script...
machine# setting up /etc...
machine# starting systemd...
machine# [    4.623573] systemd[1]: Inserted module 'autofs4'
machine# [    4.680266] NET: Registered protocol family 10
machine# [    4.682690] Segment Routing with IPv6
machine# [    4.715007] systemd[1]: systemd 243 running in system mode. (+PAM +AUDIT -SELINUX +IMA +APPARMOR +SMACK -SYSVINIT +UTMP -LIBCRYPTSETUP +GCRYPT -GNUTLS +ACL +XZ +LZ4 +SECCOMP +BLKID -ELFUTILS +KMOD +IDN2 -IDN +PCRE2 default-hierarchy=hybrid)
machine# [    4.718562] systemd[1]: Detected virtualization kvm.
machine# [    4.719445] systemd[1]: Detected architecture x86-64.
machine# [    4.723123] systemd[1]: Set hostname to <machine>.
machine# [    4.728455] systemd[1]: Initializing machine ID from random generator.
machine# [    4.835498] systemd-fstab-generator[365]: Checking was requested for "store", but it is not a device.
machine# [    4.839726] systemd-fstab-generator[365]: Checking was requested for "shared", but it is not a device.
machine# [    4.844503] systemd-fstab-generator[365]: Checking was requested for "xchg", but it is not a device.
machine# [    5.231891] systemd[1]: cgroup compatibility translation between legacy and unified hierarchy settings activated. See cgroup-compat debug messages for details.
machine# [    5.234711] systemd[1]: Created slice system-getty.slice.
machine# [    5.236142] systemd[1]: Created slice User and Session Slice.
machine# [    5.237219] systemd[1]: Started Dispatch Password Requests to Console Directory Watch.
machine# [    5.238595] systemd[1]: Started Forward Password Requests to Wall Directory Watch.
machine# [    5.348570] EXT4-fs (vda): re-mounted. Opts: (null)
machine# [    5.391364] bridge: filtering via arp/ip/ip6tables is no longer available by default. Update your scripts to load br_netfilter if you need this.
machine# [    5.428984] tun: Universal TUN/TAP device driver, 1.6
machine# [    5.449963] loop: module loaded
machine# [    6.574608] audit: type=1130 audit(1572389029.990:2): pid=1 uid=0 auid=4294967295 ses=4294967295 subj==unconfined msg='unit=systemd-udevd comm="systemd" exe="/nix/store/c6758qqsczz6gy54n2g4f70g11fj4k98-systemd-243/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
machine# [    6.666867] audit: type=1130 audit(1572389030.082:3): pid=1 uid=0 auid=4294967295 ses=4294967295 subj==unconfined msg='unit=systemd-journald comm="systemd" exe="/nix/store/c6758qqsczz6gy54n2g4f70g11fj4k98-systemd-243/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
machine# [    6.568513] systemd-modules-load[377]: Failed to find module 'gcov-proc'
machine# [    6.575081] systemd-modules-load[377]: Inserted module 'bridge'
machine# [    6.587185] systemd-modules-load[377]: Inserted module 'macvlan'
machine# [    6.594991] systemd-modules-load[377]: Inserted module 'tap'
machine# [    6.722188] systemd-journald[376]: Received client request to flush runtime journal.
machine# [    6.746667] systemd-modules-load[377]: Inserted module 'tun'[    6.869771] audit: type=1130 audit(1572389030.285:4): pid=1 uid=0 auid=4294967295 ses=4294967295 subj==unconfined msg='unit=systemd-journal-flush comm="systemd" exe="/nix/store/c6758qqsczz6gy54n2g4f70g11fj4k98-systemd-243/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
machine#
machine# [    6.768021] systemd-modules-load[377]: Inserted module 'loop'
machine# [    6.785555] systemd-udevd[382]: Network interface NamePolicy= disabled on kernel command line, ignoring.
machine# [    6.804411] systemd-udevd[382]: /nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/11-dm-lvm.rules:40 Invalid value for OPTIONS key, ignoring: 'event_timeout=180'
machine# [    6.932316] audit: type=1130 audit(1572389030.348:5): pid=1 uid=0 auid=4294967295 ses=4294967295 subj==unconfined msg='unit=systemd-tmpfiles-setup comm="systemd" exe="/nix/store/c6758qqsczz6gy54n2g4f70g11fj4k98-systemd-243/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
machine# [    6.831970] systemd-udevd[382]: /nix/store/3ylmv6jwvck12pb7375z7769ds0kkch0-udev-rules/11-dm-lvm.rules:40 The line takes no effect, ignoring.
machine# [    6.846541] systemd[1]: Starting Flush Journal to Persistent Storage...[    6.976705] audit: type=1127 audit(1572389030.392:6): pid=485 uid=0 auid=4294967295 ses=4294967295 subj==unconfined msg=' comm="systemd-update-utmp" exe="/nix/store/c6758qqsczz6gy54n2g4f70g11fj4k98-systemd-243/lib/systemd/systemd-update-utmp" hostname=? addr=? terminal=? res=success'
machine#
machine# [    6.994552] audit: type=1130 audit(1572389030.410:7): pid=1 uid=0 auid=4294967295 ses=4294967295 subj==unconfined msg='unit=systemd-update-utmp comm="systemd" exe="/nix/store/c6758qqsczz6gy54n2g4f70g11fj4k98-systemd-243/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
machine# [    6.889717] systemd[1]: Started Flush Journal to Persistent Storage.
machine# [    6.899167] systemd[1]: Starting Create Volatile Files and Directories...
machine# [    6.908171] systemd[1]: Started Create Volatile Files and Directories.
machine# [    7.038772] audit: type=1130 audit(1572389030.454:8): pid=1 uid=0 auid=4294967295 ses=4294967295 subj==unconfined msg='unit=systemd-journal-catalog-update comm="systemd" exe="/nix/store/c6758qqsczz6gy54n2g4f70g11fj4k98-systemd-243/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
machine# [    6.919477] systemd[1]: Starting Rebuild Journal Catalog...[    7.049931] input: Power Button as /devices/LNXSYSTM:00/LNXPWRBN:00/input/input3
machine#
machine# [    6.938540] systemd[1]: Starting Update UTMP about System Boot/Shutdown...
machine# [    7.060095] ACPI: Power Button [PWRF]
machine# [    6.952426] systemd[1]: Started Update UTMP about System Boot/Shutdown.[    7.077204] audit: type=1130 audit(1572389030.493:9): pid=1 uid=0 auid=4294967295 ses=4294967295 subj==unconfined msg='unit=systemd-update-done comm="systemd" exe="/nix/store/c6758qqsczz6gy54n2g4f70g11fj4k98-systemd-243/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
machine#
machine# [    6.969442] systemd[1]: Started Rebuild Journal Catalog.
machine# [    6.974360] systemd[1]: Starting Update is Completed...
machine# [    6.981772] systemd[1]: Started Update is Completed.
machine# [    7.166230] parport_pc 00:04: reported by Plug and Play ACPI
machine# [    7.175970] Floppy drive(s): fd0 is 2.88M AMI BIOS
machine# [    7.180644] parport0: PC-style at 0x378, irq 7 [PCSPP(,...)]
machine# [    7.197113] FDC 0 is a S82078B
machine# [    7.231414] Linux agpgart interface v0.103
machine# [    7.153034] systemd-udevd[478]: Using default interface naming scheme 'v243'.
machine# [    7.288156] piix4_smbus 0000:00:01.3: SMBus Host Controller at 0x700, revision 0
machine# [    7.181482] systemd-udevd[478]: ethtool: autonegotiation is unset or enabled, the speed and duplex are not writable.
machine# [    7.211676] systemd-udevd[489]: Using default interface naming scheme 'v243'.
machine# [    7.231254] systemd-udevd[489]: ethtool: autonegotiation is unset or enabled, the speed and duplex are not writable.
machine# [    7.371888] mousedev: PS/2 mouse device common for all mice
machine# [    7.357998] systemd[1]: Found device /dev/ttyS0.
machine# [    7.420442] systemd[1]: Found device Virtio network device.
machine# [    7.553132] systemd-udevd[489]: ethtool: autonegotiation is unset or enabled, the speed and duplex are not writable.
machine# [    7.563646] systemd[1]: Found device /dev/hvc0.
machine# [    7.690352] [drm] Found bochs VGA, ID 0xb0c0.
machine# [    7.691326] [drm] Framebuffer size 16384 kB @ 0xfd000000, mmio @ 0xfebd0000.
machine# [    7.712982] [TTM] Zone  kernel: Available graphics memory: 183754 kiB
machine# [    7.714874] [TTM] Initializing pool allocator
machine# [    7.727518] [TTM] Initializing DMA pool allocator
machine# [    7.741634] fbcon: bochsdrmfb (fb0) is primary device
machine# [    7.759941] Console: switching to colour frame buffer device 128x48
machine# [    7.788171] bochs-drm 0000:00:02.0: fb0: bochsdrmfb frame buffer device
machine# [    7.797474] [drm] Initialized bochs-drm 1.0.0 20130925 for 0000:00:02.0 on minor 0
machine# [    7.874970] ppdev: user-space parallel port driver
machine# [    7.882483] udevadm[403]: systemd-udev-settle.service is deprecated.
machine# [    8.093524] input: ImExPS/2 Generic Explorer Mouse as /devices/platform/i8042/serio1/input/input4
machine# [    8.219589] audit: type=1130 audit(1572389031.635:10): pid=1 uid=0 auid=4294967295 ses=4294967295 subj==unconfined msg='unit=systemd-udev-settle comm="systemd" exe="/nix/store/c6758qqsczz6gy54n2g4f70g11fj4k98-systemd-243/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
machine# [    8.108444] [    8.229768] audit: type=1130 audit(1572389031.645:11): pid=1 uid=0 auid=4294967295 ses=4294967295 subj==unconfined msg='unit=backdoor comm="systemd" exe="/nix/store/c6758qqsczz6gy54n2g4f70g11fj4k98-systemd-243/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
machine# systemd[1]: Started udev Wait for Complete Device Initialization.
machine# [    8.152651] systemd[1]: Reached target System Initialization.
machine# connecting to host...
machine# [    8.180631] systemd[1]: Started Daily Cleanup of Temporary Directories.
machine# [    8.310564] 8021q: 802.1Q VLAN Support v1.8
machine# [    8.213106] dhcpcd[512]: dev: loaded udev
machine# [    8.249551] fvbqc481jlcbak12lw9271w53shyyrqx-audit-disable[510]: No rules
machine# [    8.260761] systemd[1]: Reached target Timers.
machine# [    8.272562] nscd[519]: 519 monitoring file `/etc/passwd` (1)
machine# [    8.415219] cfg80211: Loading compiled-in X.509 certificates for regulatory database
machine# [    8.308591] systemd[1]: Listening on D-Bus System Message Bus Socket.
machine# [    8.321602] nscd[519]: 519 monitoring directory `/etc` (2)
machine# [    8.336660] systemd[1]: Listening on Nix Daemon Socket.[    8.457078] cfg80211: Loaded X.509 cert 'sforshee: 00b28ddf47aef9cea7'
machine#
machine# [    8.461308] platform regulatory.0: Direct firmware load for regulatory.db failed with error -2
machine# [    8.463046] cfg80211: failed to load regulatory.db
machine: connected to guest root shell
machine: (connecting took 9.20 seconds)
(9.28 seconds)
machine# [    8.372858] nscdsh: cannot set terminal process group (-1): Inappropriate ioctl for device
machine# [519]: 519 monitoring file `/etc/group` (3)sh: no job control in this shell
machine#
machine# [    8.391742] systemd[1]: Reached target Sockets.
machine# [    8.403411] nscd[519]: 519 monitoring directory `/etc` (2)
machine# [    8.416700] systemd[1]: Reached target Basic System.
machine# [    8.422449] nscd[519]: 519 monitoring file `/etc/hosts` (4)
machine# [    8.439541] systemd[1]: Starting Kernel Auditing...
machine# [    8.455621] nscd[519]: 519 monitoring directory `/etc` (2)
machine# [    8.465772] systemd[1]: Started backdoor.service.
machine# [    8.476974] dbus-daemon[527]: dbus[527]: Unknown username "systemd-timesync" in message bus configuration file
machine# [    8.485664] nscd[519]: 519 disabled inotify-based monitoring for file `/etc/resolv.conf': No such file or directory
machine# [    8.489652] systemd[1]: Starting DHCP Client...
machine# [    8.493486] nscd[519]: 519 stat failed for file `/etc/resolv.conf'; will try again later: No such file or directory
machine# [    8.501326] systemd[1]: Starting Name Service Cache Daemon...
machine# [    8.506630] nscd[519]: 519 monitoring file `/etc/services` (5)
machine# [    8.513514] systemd[1]: Starting resolvconf update...
machine# [    8.518357] nscd[519]: 519 monitoring directory `/etc` (2)
machine# [    8.521656] systemd[1]: Started Kernel Auditing.
machine# [    8.525574] nscd[519]: 519 disabled inotify-based monitoring for file `/etc/netgroup': No such file or directory
machine# [    8.536891] systemd[1]: Listening on Load/Save RF Kill Switch Status /dev/rfkill Watch.
machine# [    8.541154] nscd[519]: 519 stat failed for file `/etc/netgroup'; will try again later: No such file or directory
machine# [    8.548298] systemd[1]: Started D-Bus System Message Bus.
machine# [    8.570600] systemd[1]: nscd.service: Succeeded.
machine# [    8.585651] systemd[1]: Stopped Name Service Cache Daemon.
machine# [    8.598438] systemd[1]: Starting Name Service Cache Daemon...
machine# [    8.608848] nscd[574]: 574 monitoring file `/etc/passwd` (1)
machine# [    8.616425] nscd[574]: 574 monitoring directory `/etc` (2)
machine# [    8.648718] systemd[1]: Started resolvconf update.
machine# [    8.667594] nscd[574]: 574 monitoring file `/etc/group` (3)
machine# [    8.801302] 8021q: adding VLAN 0 to HW filter on device eth1
machine# [    8.690169] systemd[1]: Reached target Network (Pre).
machine# [    8.701882] nscd[574]: 574 monitoring directory `/etc` (2)
machine# [    8.716014] wghxxjnb0syrsw71da2g0a4g8s9k5s8m-unit-script-network-addresses-eth1-start[576]: adding address 192.168.1.1/24... done
machine# [    8.735664] 3cslp54f0lrhf0b1sil9b8vbdy33wf21-unit-script-network-link-eth1-start[577]: Configuring link...
machine# [    8.743385] 3cslp54f0lrhf0b1sil9b8vbdy33wf21-unit-script-network-link-eth1-start[577]: bringing up interface... done
machine# [    8.758164] systemd[1]: Starting Address configuration of eth1...
machine# [    8.768285] nscd[574]: 574 monitoring file `/etc/hosts` (4)
machine# [    8.784782] systemd[1]: Starting Link configuration of eth1...
machine# [    8.796499] nscd[574]: 574 monitoring directory `/etc` (2)
machine# [    8.808453] systemd[1]: Started Name Service Cache Daemon.
machine# [    8.820452] nscd[574]: 574 monitoring file `/etc/resolv.conf` (5)
machine# [    8.830931] systemd[1]: Reached target Host and Network Name Lookups.
machine# [    8.840032] nscd[574]: 574 monitoring directory `/etc` (2)
machine# [    8.848834] systemd[1]: Reached target User and Group Name Lookups.
machine# [    8.856022] nscd[574]: 574 monitoring file `/etc/services` (6)
machine# [    8.866478] systemd[1]: Starting Login Service...
machine# [    8.874671] nscd[574]: 574 monitoring directory `/etc` (2)
machine# [    8.883155] systemd[1]: Started Link configuration of eth1.
machine# [    8.889315] nscd[574]: 574 disabled inotify-based monitoring for file `/etc/netgroup': No such file or directory
machine# [    8.899547] systemd[1]: Reached target All Network Interfaces (deprecated).
machine# [    8.906762] nscd[574]: 574 stat failed for file `/etc/netgroup'; will try again later: No such file or directory
machine# [    8.916893] systemd[1]: Started Address configuration of eth1.
machine# [    8.922056] systemd[1]: Starting Networking Setup...
machine# [    8.954374] systemd[1]: Started Networking Setup.
machine# [    8.957809] systemd[1]: Starting Extra networking commands....
machine# [    8.975476] systemd[1]: Started Extra networking commands..
machine: exit status 0
machine# [    8.986301] systemd[1]: Reached target Network.
(9.90 seconds)
machine: must succeed: fc-match sans-serif | grep '"Cantarell"'
machine# [    8.998524] systemd[1]: Starting Permit User Sessions...
machine# [    9.017698] systemd[1]: Started Permit User Sessions.
machine# [    9.022114] systemd[1]: Started Getty on tty1.
machine# [    9.030159] systemd[1]: Reached target Login Prompts.
machine: exit status 0
(0.14 seconds)
machine: must succeed: fc-match monospace | grep '"Source Code Pro"'
machine: exit status 0
(0.10 seconds)
machine: must succeed: fc-match emoji | grep '"Twitter Color Emoji"'
machine: exit status 0
(0.12 seconds)
(10.26 seconds)
collecting coverage data
machine: running command: test -e /sys/kernel/debug/gcov
machine: exit status 1
(0.00 seconds)
(0.00 seconds)
syncing
machine: running command: sync
machine# [    9.638208] 8021q: adding VLAN 0 to HW filter on device eth0
machine# [    9.522565] dhcpcd[512]: eth0: waiting for carrier
machine# [    9.526664] dhcpcd[512]: eth0: carrier acquired
machine: exit status 0
(0.19 seconds)
(0.19 seconds)
test script finished in 10.46s
cleaning up
killing machine (pid 6)
(0.00 seconds)
vde_switch: EOF on stdin, cleaning up and exiting
vaaade_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/qyvcbdsiwa4lr84y5ssyjd1byybagpxv-vm-test-run-fontconfig-default-fonts
</pre>
