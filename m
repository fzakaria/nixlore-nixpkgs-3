From: "noqqe" <noqqe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python-systemd: gcc build error
Date: Mon, 12 Jun 2017 12:41:58 +0000
Message-ID: <26530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26530
X-GitHub-Login: noqqe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

systemd build error with gcc

```
13:42 root@nixe:~ # nixos-rebuild switch --upgrade
downloading Nix expressions from ‘https://d3g5gsiof5omrk.cloudfront.net/nixos/unstable/nixos-17.09pre108553.0011f9065a/nixexprs.tar.xz’...
downloading ‘https://d3g5gsiof5omrk.cloudfront.net/nixos/unstable/nixos-17.09pre108553.0011f9065a/nixexprs.tar.xz’... [0/0 KiB, 0.0 KiB/s]
unpacking channels...
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/vixv5xan9drwr7b6jym9vxiv3krf813i-unit-script.drv
  /nix/store/01z8f3g5zbv51c2laik9i7pzh5f3z12p-unit-cron.service.drv
  /nix/store/cif59k5qq15abc59nbrxfjx411p7g79y-unit-script.drv
  /nix/store/0s80ykrvy6jaaiy5z4a9w1riv1q328wz-unit-nix-gc.service.drv
  /nix/store/0zwwg6z9jqsz6dalm6ap140vp77pca6x-unit-mdadm-grow-continue-.service.drv
  /nix/store/1qgi4466wygp9irfbyjcg0wl507xvz0n-unit-udisks2.service.drv
  /nix/store/1qppf22pijc67vmjim1rl4k23dszq7gq-unit-mlmmj-maintd.service.drv
  /nix/store/pcfgdd8id7mnj4ixxpxghfcsa19fqf8s-unit-script.drv
  /nix/store/1r9r451ways9p1h0ss0mz17ddl4fl2ab-unit-nixos-upgrade.service.drv
  /nix/store/1vi4fv5cw5dbcqlnnsazgf3k6c52wp1k-unit-firewall.service.drv
  /nix/store/2gd41n7slyzlv73bj2hkqw69bp3fg8zx-unit-rngd.service.drv
  /nix/store/35w7lv5m0mf1c2h8qrdwfdbj0rak1bzp-unit-dhcpcd.service.drv
  /nix/store/yrlv36k3gdqfh4nvz8vczhig2n3jqrh5-unit-script.drv
  /nix/store/38w3p4y08kskjjhrlwb8lc7b8j72qi5s-unit-grafana.service.drv
  /nix/store/c69q3ksfzgjf4hz54n92jhrj5crb6gfb-python2.7-python-systemd-231.drv
  /nix/store/8z0lhy3nsdf9yii9yfyfjmqwhd5yjcmi-fail2ban-0.9.6.drv
  /nix/store/1wyzh1s1pdqbllsbn7a1j6a52grzj2gw-system-path.drv
  /nix/store/3vkqb2h1vwq7kzcivjshlx95g6cca0by-unit-systemd-fsck-.service.drv
  /nix/store/4jmxglgz3md4xmyshf1wxlhjk1l7qr57-unit-systemd-modules-load.service.drv
  /nix/store/m7y129z9n2ns3fypx2dv5g4j8sq3mkxa-unit-script.drv
  /nix/store/4q26m1jd9w7j05vpls5kb3xqc5l9isqz-unit-httpd.service.drv
  /nix/store/aslx4wpjkq8v36wwl23msj0wj81dyjdh-unit-script.drv
  /nix/store/qss2h9cv63backss3hnyvlilx4cc0hlv-unit-script.drv
  /nix/store/5hjf8gnllh7c69cdwkdl6xf72vp4ldhw-unit-mysql.service.drv
  /nix/store/1s6wc8c7wxkxm304dm5gxi50mqhz2x91-unit-script.drv
  /nix/store/2chhybxq589fj26r69cldzxdbj77b063-unit-script.drv
  /nix/store/7fb8ic8wg37d5cjq0a9abjm59wgz8hdr-unit-nscd.service.drv
  /nix/store/8dpwcbmpx9bkngd5ii6hqwjhphb15j08-unit-polkit.service.drv
  /nix/store/wd9a5x7ap87f595s585g75m6p2dz51wx-unit-script.drv
  /nix/store/9bgglwz4vyrm3clwg3anhqbvbm9iazn8-unit-post-resume.service.drv
  /nix/store/afvib8738nxk76fr7i53hj2fcfzib3bj-unit-nix-daemon.service.drv
  /nix/store/avrzq168gsvqkni5hjv85gx3nlgxxx9b-unit-console-getty.service-disabled.drv
  /nix/store/b5adjz6rdqdlzd9pj7wnn2say6chbbqi-unit-remote-fs.target.drv
  /nix/store/b95q78qgx64yq4c70hfwmqnxal0zimlb-unit-keys.target.drv
  /nix/store/9fikch4g9c2svv80js94fj5brl965sa2-unit-script.drv
  /nix/store/c0d6ha0d5iay5g5w7p0l6k28mnli15lp-unit-sshd.service.drv
  /nix/store/c2hx5ba58qp50nfr0rll3cd6lczwnqga-unit-systemd-logind.service.drv
  /nix/store/cabvrhc42a1cy2h4hfcq6f4qwpssdbqa-unit-systemd-user-sessions.service.drv
  /nix/store/cp8pm966dcg5hfddl3ml9s763v20gfkd-unit-systemd-journald.service.drv
  /nix/store/wzkzcskyf440jjf204pg7201j40y9cbc-unit-script.drv
  /nix/store/cyxyxz20q3drbiw534vim86j0gsqq437-unit-prepare-kexec.service.drv
  /nix/store/d1baxkg0by5if6nsbwlig3g6yrdfw8zk-unit-update-locatedb.timer.drv
  /nix/store/f16z05xm88jbylbqbbpw64590whj79f6-unit-systemd-journal-flush.service.drv
  /nix/store/712s901idf440bp9p32530l8ic7fx1cb-unit-script.drv
  /nix/store/n6ffwbc1xlnwww7bw35xcc9ibsyh05q8-unit-script.drv
  /nix/store/s3innjnbbapgafkvv02gcxgd2ys10mn1-unit-script.drv
  /nix/store/xgb95ykd9c5ic57lhbnbic044yvkilb2-unit-script.drv
  /nix/store/f1716jx88cprzz70p479iq8nxzzflhjr-unit-container-.service.drv
  /nix/store/f24nkphcwrmkq88fwrw6726aylgxdcwk-unit-rezeptionistin.service.drv
  /nix/store/fhvxv0h1qrmkwm1hhig6k7wz6nwfmj2s-unit-script.drv
  /nix/store/kvydw9kn6vk3w062iisxn0q1mjymrkmw-unit-script.drv
  /nix/store/fm581x10y4710j79cx2xwzfb0zf6hbqg-unit-influxdb.service.drv
  /nix/store/fq2yqvfkfrabc0ny78g7l46ymr98aasy-unit-user-.service.drv
  /nix/store/g0xjg1w5ic4dabcs6dhmfgb7cy2dzn4w-unit-cpufreq.service.drv
  /nix/store/gc0mg693q8iy38v4daxisb54k3zhq9pv-unit-systemd-udevd.service.drv
  /nix/store/gm89xg7x2zx5g8mnp3dh2fs667373jw8-unit-local-fs.target.drv
  /nix/store/hhannhnhn4zx3kdacbr5bgfary6j0lcw-unit-sensorfetcher.service.drv
  /nix/store/hhybwyph5fim6ysbp9m5ywvg29lfag62-unit-tor.service.drv
  /nix/store/i0q81wi0dg5rv9s0mnbcfd9fzcz0chbw-unit-fs.target.drv
  /nix/store/ij6bib8jv3zcxvc50bjrjhnyvvxcc1bv-unit-network-interfaces.target.drv
  /nix/store/ikb45svplhsc2b7cv819zlsvnkhgqfhi-unit-mlmmj-maintd.timer.drv
  /nix/store/5zdvl2ddnxc3qrgdspy4m5bvyb8w6pii-unit-script.drv
  /nix/store/q25rhiwhwf87dvw5p830yj3ijzc2v4hk-unit-script.drv
  /nix/store/izdsdgbkwn49s07phaa7dqhad3q17m4n-unit-network-addresses-ens192.service.drv
  /nix/store/dp63zv7j7ldyik6df2d6cpvdc52baxs4-unit-script.drv
  /nix/store/j6hcwzmipxd72lcnyh8zn6c9gl7r6cnf-unit-ntpd.service.drv
  /nix/store/jrdyn41gjqfbximrrgx47b7951230gxh-unit-systemd-update-utmp.service.drv
  /nix/store/ks8gjjb9b61pl2vmnz6ms5lx1rpss8qa-unit-systemd-backlight-.service.drv
  /nix/store/kz0m76i77gyk96xzrcrdh5zic6x3dr0f-unit-systemd-random-seed.service.drv
  /nix/store/6c0bhk1a4a3z6h2xs5nsncwlb3ws79xc-unit-script.drv
  /nix/store/kzp8xciwsw82zadv378azyc5i92glxrz-unit-update-locatedb.service.drv
  /nix/store/7mwaqk5183vp294qw681fg3zljkqj3c8-unit-script.drv
  /nix/store/ljhyykz3ka1l0d6zlv96phv3fxhv5vkk-unit-network-local-commands.service.drv
  /nix/store/m9jrb9vj8jg9b8qh7b3zqgff3f0z6jif-unit-systemd-sysctl.service.drv
  /nix/store/mgk88cmkrcx2r6l9zxd92fs0cbfrwq8g-unit-mdadm-shutdown.service.drv
  /nix/store/mxag84mv7zd05bvrga9v9syjp1vzx1bi-unit-mdmon-.service.drv
  /nix/store/3s5076dq0dxd8j28nxcqsijncrpngpxn-unit-script.drv
  /nix/store/nf3ica6f86a026q6l1217mqhwkz47jv9-unit-network-link-ens192.service.drv
  /nix/store/88w1csxvyabc83lmpwfcv5bp1qpgiz9z-unit-script.drv
  /nix/store/7f8yggx8f7cca820m4rygb4bfr5c0j8h-znc.conf.drv
  /nix/store/cmx33a3bhcvr11p0ma0ayfknyby32d2c-znc-modules.drv
  /nix/store/zk2ps4zv1npwv19iiimvfqa4vf822sdb-unit-script.drv
  /nix/store/p5f7x2y9svyvnig2xbcmf5kmkknfzvkc-unit-znc.service.drv
  /nix/store/fv8ydx4y6yvshqa6j6ylh1l83c87xwnk-vconsole.conf.drv
  /nix/store/p7l3rb7whz2gp4fzm3d7kim44lfyh08y-unit-systemd-vconsole-setup.service.drv
  /nix/store/pl6cqggzsrz9j5zq1d8jsq7gm18i3hi4-unit-nix-daemon.socket.drv
  /nix/store/chigx45rbnnym9zi6qigk4vxafgr7mwx-unit-script.drv
  /nix/store/plxd786yh1dyc1z5rdf55fab4z82iq6s-unit-network-setup.service.drv
  /nix/store/r44l86nw911iqws75xzxw6s4plpl3mfc-unit-getty-.service.drv
  /nix/store/rrv4qppmajgscyzgx5v3fqrklzlhw5iv-unit-post-resume.target.drv
  /nix/store/syw4qpbydwv6j5pnjpgz31bq49055g0c-unit-systemd-journal-gatewayd.socket.drv
  /nix/store/v43xnv71967vlvms12mp43cz60vva7d4-unit-systemd-binfmt.service.drv
  /nix/store/dhcb1la4lk6pzlldag77sxs9b5algmdm-dbus-1.drv
  /nix/store/vajn58cymh4zihiy9cyqm69z7sn8ch3s-unit-dbus.service.drv
  /nix/store/njd1213iw1h8f5yacqrlkx1cpkfck3ac-unit-script.drv
  /nix/store/w0n3n3lxz1disqngqm0k8zykr5vxm32p-unit-pre-sleep.service.drv
  /nix/store/w2h07nc32b61mpdsb9pvcyp64dlhp165-unit-nix-optimise.service.drv
  /nix/store/w2wwqj896ixdbyzrxyfb4y9yagy4nf4y-unit-serial-getty-.service.drv
  /nix/store/w7jf2k3gnrgm8mjbk587bny6gcdrhj3b-unit-network-online.target.drv
  /nix/store/xdfigynkah2a8xvyzvaa4d420scf1nhv-unit-save-hwclock.service.drv
  /nix/store/xk21ix4x8nlgdii89wvmayc298gky7fg-unit-systemd-remount-fs.service.drv
  /nix/store/vcwq3ciz116fh8aah09b3gaybnkc05mk-unit-script.drv
  /nix/store/yg5clblb9r7cvys1b4j0anabx3laqwwd-unit-postfix.service.drv
  /nix/store/h7ffvyl3hgbf2s7jah6h38kyqx3gwhbd-unit-script.drv
  /nix/store/yvsd6ifxdqv83m433mxszkxc5rbzjvxr-unit-fail2ban.service.drv
  /nix/store/zlc3axbglhf0jid8banwlrnn2f745cpa-unit-container-getty-.service.drv
  /nix/store/01iw6vy2ml33ycwsdy1n58sfi8hzbsgn-system-units.drv
  /nix/store/1n9icwvcxh4w981rfcaypfd5bdd4zidp-users-groups.json.drv
  /nix/store/2r80z1dfsf394zcmlq73zrdhw4h0ls1s-initrd.drv
  /nix/store/3csl1whl68xnzjw0x57niipfxw5nnj6s-xscreensaver.pam.drv
  /nix/store/7lqrwk3lxyakpz5djhi21x368s7b7r5a-xlock.pam.drv
  /nix/store/94spspsnyl5m8abbhl2ysj0dm2gv7ym1-usermod.pam.drv
  /nix/store/awivf5ncjhadf5w59jg7x0zlpn527vjj-userdel.pam.drv
  /nix/store/gmj5dppfs9q99jgckav8wjyqnp9bgkkv-system-crontab.drv
  /nix/store/bj06kgjfsb08c5vy8dbpaip3yq7pmsy6-crontabs.drv
  /nix/store/dndc4gzd0qy40zp9zc19xzlcmjllsl9p-unit-ssh-agent.service.drv
  /nix/store/lqlnpylzq0lds31f5myncf1wf3shz1wh-unit-dbus.socket.drv
  /nix/store/msqdr10m3gzsishs0nqacy082nvv1p78-unit-graphical-session.target.drv
  /nix/store/hxcha4dvybkjxqdr36k1y0cfyw8a59r5-user-units.drv
  /nix/store/jkbdw6sbwdrnjm3vfq9hqspnc30k1vji-useradd.drv
  /nix/store/x7gp94viqpn6lyx2yzj7p5nsfyq0hghl-useradd.pam.drv
  /nix/store/xmyr1146hj73x5239hz8ba06yc8ffc5h-vlock.pam.drv
  /nix/store/baxkxhsdp5q7d231m7f2nvhlp1fc3xpm-etc.drv
  /nix/store/wkh44ky10ama0517x55kxb28xmv73mcf-nixos-system-nixe.k4cg.org-17.09pre108553.0011f9065a.drv
building path(s) ‘/nix/store/hg2kx1l33lm3slr3kzvhx0gd0r87lkdl-users-groups.json’
building path(s) ‘/nix/store/r4n3xhwn7s1qw1icmw5bpgigg1j42384-useradd’
building path(s) ‘/nix/store/vf9a1aiy7irg66iycks2349ff5ni3kk2-initrd’
building path(s) ‘/nix/store/m33b51ybyrn8rwzryp0jzcqlf7mf5nss-python2.7-python-systemd-231’
unpacking sources
unpacking source archive /nix/store/1h7zfabzbnz6jxxd5x5gpdblhppkfqgm-v231.tar.gz
source root is python-systemd-231
setting SOURCE_DATE_EPOCH to timestamp 1446040973 of file python-systemd-231/systemd/test/test_journal.py
patching sources
configuring
building
running bdist_wheel
running build
running build_py
package init file 'systemd/test/__init__.py' not found (or not a regular file)
creating build
creating build/lib.linux-x86_64-2.7
creating build/lib.linux-x86_64-2.7/systemd
copying systemd/__init__.py -> build/lib.linux-x86_64-2.7/systemd
copying systemd/journal.py -> build/lib.linux-x86_64-2.7/systemd
copying systemd/daemon.py -> build/lib.linux-x86_64-2.7/systemd
creating build/lib.linux-x86_64-2.7/systemd/test
copying systemd/test/test_daemon.py -> build/lib.linux-x86_64-2.7/systemd/test
copying systemd/test/test_journal.py -> build/lib.linux-x86_64-2.7/systemd/test
running build_ext
building 'systemd/_journal' extension
creating build/temp.linux-x86_64-2.7
creating build/temp.linux-x86_64-2.7/systemd
gcc -fno-strict-aliasing -g -O2 -DNDEBUG -g -fwrapv -O3 -Wall -Wstrict-prototypes -fPIC -DPACKAGE_VERSION="231" -DLIBSYSTEMD_VERSION=233 -I/nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include -I/nix/store/xfxxk3jccdfvrpcwzrnd9jllm6jzhk1r-python-2.7.13/include/python2.7 -c systemd/_journal.c -o build/temp.linux-x86_64-2.7/systemd/_journal.o
gcc -fno-strict-aliasing -g -O2 -DNDEBUG -g -fwrapv -O3 -Wall -Wstrict-prototypes -fPIC -DPACKAGE_VERSION="231" -DLIBSYSTEMD_VERSION=233 -I/nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include -I/nix/store/xfxxk3jccdfvrpcwzrnd9jllm6jzhk1r-python-2.7.13/include/python2.7 -c systemd/pyutil.c -o build/temp.linux-x86_64-2.7/systemd/pyutil.o
gcc -pthread -shared -lgcc_s build/temp.linux-x86_64-2.7/systemd/_journal.o build/temp.linux-x86_64-2.7/systemd/pyutil.o -L/nix/store/61b3y2wxvhn9fc16q3yk0wh27apm14h7-systemd-233-lib/lib -L/nix/store/xfxxk3jccdfvrpcwzrnd9jllm6jzhk1r-python-2.7.13/lib -lsystemd -lpython2.7 -o build/lib.linux-x86_64-2.7/systemd/_journal.so
building 'systemd/_reader' extension
gcc -fno-strict-aliasing -g -O2 -DNDEBUG -g -fwrapv -O3 -Wall -Wstrict-prototypes -fPIC -DPACKAGE_VERSION="231" -DLIBSYSTEMD_VERSION=233 -I/nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include -I/nix/store/xfxxk3jccdfvrpcwzrnd9jllm6jzhk1r-python-2.7.13/include/python2.7 -c systemd/_reader.c -o build/temp.linux-x86_64-2.7/systemd/_reader.o
systemd/_reader.c: In function 'Reader_next':
systemd/_reader.c:362:16: warning: 'r' may be used uninitialized in this function [-Wmaybe-uninitialized]
         return PyBool_FromLong(r);
                ^
gcc -fno-strict-aliasing -g -O2 -DNDEBUG -g -fwrapv -O3 -Wall -Wstrict-prototypes -fPIC -DPACKAGE_VERSION="231" -DLIBSYSTEMD_VERSION=233 -I/nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include -I/nix/store/xfxxk3jccdfvrpcwzrnd9jllm6jzhk1r-python-2.7.13/include/python2.7 -c systemd/pyutil.c -o build/temp.linux-x86_64-2.7/systemd/pyutil.o
gcc -fno-strict-aliasing -g -O2 -DNDEBUG -g -fwrapv -O3 -Wall -Wstrict-prototypes -fPIC -DPACKAGE_VERSION="231" -DLIBSYSTEMD_VERSION=233 -I/nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include -I/nix/store/xfxxk3jccdfvrpcwzrnd9jllm6jzhk1r-python-2.7.13/include/python2.7 -c systemd/strv.c -o build/temp.linux-x86_64-2.7/systemd/strv.o
gcc -pthread -shared -lgcc_s build/temp.linux-x86_64-2.7/systemd/_reader.o build/temp.linux-x86_64-2.7/systemd/pyutil.o build/temp.linux-x86_64-2.7/systemd/strv.o -L/nix/store/61b3y2wxvhn9fc16q3yk0wh27apm14h7-systemd-233-lib/lib -L/nix/store/xfxxk3jccdfvrpcwzrnd9jllm6jzhk1r-python-2.7.13/lib -lsystemd -lpython2.7 -o build/lib.linux-x86_64-2.7/systemd/_reader.so
building 'systemd/_daemon' extension
gcc -fno-strict-aliasing -g -O2 -DNDEBUG -g -fwrapv -O3 -Wall -Wstrict-prototypes -fPIC -DPACKAGE_VERSION="231" -DLIBSYSTEMD_VERSION=233 -I/nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include -I/nix/store/xfxxk3jccdfvrpcwzrnd9jllm6jzhk1r-python-2.7.13/include/python2.7 -c systemd/_daemon.c -o build/temp.linux-x86_64-2.7/systemd/_daemon.o
gcc -fno-strict-aliasing -g -O2 -DNDEBUG -g -fwrapv -O3 -Wall -Wstrict-prototypes -fPIC -DPACKAGE_VERSION="231" -DLIBSYSTEMD_VERSION=233 -I/nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include -I/nix/store/xfxxk3jccdfvrpcwzrnd9jllm6jzhk1r-python-2.7.13/include/python2.7 -c systemd/pyutil.c -o build/temp.linux-x86_64-2.7/systemd/pyutil.o
gcc -pthread -shared -lgcc_s build/temp.linux-x86_64-2.7/systemd/_daemon.o build/temp.linux-x86_64-2.7/systemd/pyutil.o -L/nix/store/61b3y2wxvhn9fc16q3yk0wh27apm14h7-systemd-233-lib/lib -L/nix/store/xfxxk3jccdfvrpcwzrnd9jllm6jzhk1r-python-2.7.13/lib -lsystemd -lpython2.7 -o build/lib.linux-x86_64-2.7/systemd/_daemon.so
building 'systemd/id128' extension
gcc -fno-strict-aliasing -g -O2 -DNDEBUG -g -fwrapv -O3 -Wall -Wstrict-prototypes -fPIC -DPACKAGE_VERSION="231" -DLIBSYSTEMD_VERSION=233 -I/nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include -I/nix/store/xfxxk3jccdfvrpcwzrnd9jllm6jzhk1r-python-2.7.13/include/python2.7 -c systemd/id128.c -o build/temp.linux-x86_64-2.7/systemd/id128.o
In file included from /nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include/systemd/sd-messages.h:23:0,
                 from systemd/id128.c:23:
systemd/id128-constants.h: In function 'initid128':
systemd/id128-constants.h:2:43: error: incompatible type for argument 3 of 'add_id'
 add_id(m, "SD_MESSAGE_JOURNAL_START_STR", SD_MESSAGE_JOURNAL_START_STR) JOINER
                                           ^
systemd/id128.c:101:12: note: expected 'sd_id128_t {aka union sd_id128}' but argument is of type 'char *'
 static int add_id(PyObject *module, const char* name, sd_id128_t id) {
            ^
In file included from /nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include/systemd/sd-messages.h:23:0,
                 from systemd/id128.c:23:
systemd/id128-constants.h:4:42: error: incompatible type for argument 3 of 'add_id'
 add_id(m, "SD_MESSAGE_JOURNAL_STOP_STR", SD_MESSAGE_JOURNAL_STOP_STR) JOINER
                                          ^
systemd/id128.c:101:12: note: expected 'sd_id128_t {aka union sd_id128}' but argument is of type 'char *'
 static int add_id(PyObject *module, const char* name, sd_id128_t id) {
            ^
In file included from /nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include/systemd/sd-messages.h:23:0,
                 from systemd/id128.c:23:
systemd/id128-constants.h:6:45: error: incompatible type for argument 3 of 'add_id'
 add_id(m, "SD_MESSAGE_JOURNAL_DROPPED_STR", SD_MESSAGE_JOURNAL_DROPPED_STR) JOINER
                                             ^
systemd/id128.c:101:12: note: expected 'sd_id128_t {aka union sd_id128}' but argument is of type 'char *'
 static int add_id(PyObject *module, const char* name, sd_id128_t id) {
            ^
In file included from /nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include/systemd/sd-messages.h:23:0,
                 from systemd/id128.c:23:
systemd/id128-constants.h:8:44: error: incompatible type for argument 3 of 'add_id'
 add_id(m, "SD_MESSAGE_JOURNAL_MISSED_STR", SD_MESSAGE_JOURNAL_MISSED_STR) JOINER
                                            ^
systemd/id128.c:101:12: note: expected 'sd_id128_t {aka union sd_id128}' but argument is of type 'char *'
 static int add_id(PyObject *module, const char* name, sd_id128_t id) {
            ^
In file included from /nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include/systemd/sd-messages.h:23:0,
                 from systemd/id128.c:23:
systemd/id128-constants.h:10:43: error: incompatible type for argument 3 of 'add_id'
 add_id(m, "SD_MESSAGE_JOURNAL_USAGE_STR", SD_MESSAGE_JOURNAL_USAGE_STR) JOINER
                                           ^
systemd/id128.c:101:12: note: expected 'sd_id128_t {aka union sd_id128}' but argument is of type 'char *'
 static int add_id(PyObject *module, const char* name, sd_id128_t id) {
            ^
In file included from /nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include/systemd/sd-messages.h:23:0,
                 from systemd/id128.c:23:
systemd/id128-constants.h:12:38: error: incompatible type for argument 3 of 'add_id'
 add_id(m, "SD_MESSAGE_COREDUMP_STR", SD_MESSAGE_COREDUMP_STR) JOINER
                                      ^
systemd/id128.c:101:12: note: expected 'sd_id128_t {aka union sd_id128}' but argument is of type 'char *'
 static int add_id(PyObject *module, const char* name, sd_id128_t id) {
            ^
In file included from /nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include/systemd/sd-messages.h:23:0,
                 from systemd/id128.c:23:
systemd/id128-constants.h:14:44: error: incompatible type for argument 3 of 'add_id'
 add_id(m, "SD_MESSAGE_TRUNCATED_CORE_STR", SD_MESSAGE_TRUNCATED_CORE_STR) JOINER
                                            ^
systemd/id128.c:101:12: note: expected 'sd_id128_t {aka union sd_id128}' but argument is of type 'char *'
 static int add_id(PyObject *module, const char* name, sd_id128_t id) {
            ^
In file included from /nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include/systemd/sd-messages.h:23:0,
                 from systemd/id128.c:23:
systemd/id128-constants.h:16:39: error: incompatible type for argument 3 of 'add_id'
 add_id(m, "SD_MESSAGE_BACKTRACE_STR", SD_MESSAGE_BACKTRACE_STR) JOINER
                                       ^
systemd/id128.c:101:12: note: expected 'sd_id128_t {aka union sd_id128}' but argument is of type 'char *'
 static int add_id(PyObject *module, const char* name, sd_id128_t id) {
            ^
In file included from /nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include/systemd/sd-messages.h:23:0,
                 from systemd/id128.c:23:
systemd/id128-constants.h:18:43: error: incompatible type for argument 3 of 'add_id'
 add_id(m, "SD_MESSAGE_SESSION_START_STR", SD_MESSAGE_SESSION_START_STR) JOINER
                                           ^
systemd/id128.c:101:12: note: expected 'sd_id128_t {aka union sd_id128}' but argument is of type 'char *'
 static int add_id(PyObject *module, const char* name, sd_id128_t id) {
            ^
In file included from /nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include/systemd/sd-messages.h:23:0,
                 from systemd/id128.c:23:
systemd/id128-constants.h:20:42: error: incompatible type for argument 3 of 'add_id'
 add_id(m, "SD_MESSAGE_SESSION_STOP_STR", SD_MESSAGE_SESSION_STOP_STR) JOINER
                                          ^
systemd/id128.c:101:12: note: expected 'sd_id128_t {aka union sd_id128}' but argument is of type 'char *'
 static int add_id(PyObject *module, const char* name, sd_id128_t id) {
            ^
In file included from /nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include/systemd/sd-messages.h:23:0,
                 from systemd/id128.c:23:
systemd/id128-constants.h:22:40: error: incompatible type for argument 3 of 'add_id'
 add_id(m, "SD_MESSAGE_SEAT_START_STR", SD_MESSAGE_SEAT_START_STR) JOINER
                                        ^
systemd/id128.c:101:12: note: expected 'sd_id128_t {aka union sd_id128}' but argument is of type 'char *'
 static int add_id(PyObject *module, const char* name, sd_id128_t id) {
            ^
In file included from /nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include/systemd/sd-messages.h:23:0,
                 from systemd/id128.c:23:
systemd/id128-constants.h:24:39: error: incompatible type for argument 3 of 'add_id'
 add_id(m, "SD_MESSAGE_SEAT_STOP_STR", SD_MESSAGE_SEAT_STOP_STR) JOINER
                                       ^
systemd/id128.c:101:12: note: expected 'sd_id128_t {aka union sd_id128}' but argument is of type 'char *'
 static int add_id(PyObject *module, const char* name, sd_id128_t id) {
            ^
In file included from /nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include/systemd/sd-messages.h:23:0,
                 from systemd/id128.c:23:
systemd/id128-constants.h:26:43: error: incompatible type for argument 3 of 'add_id'
 add_id(m, "SD_MESSAGE_MACHINE_START_STR", SD_MESSAGE_MACHINE_START_STR) JOINER
                                           ^
systemd/id128.c:101:12: note: expected 'sd_id128_t {aka union sd_id128}' but argument is of type 'char *'
 static int add_id(PyObject *module, const char* name, sd_id128_t id) {
            ^
In file included from /nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include/systemd/sd-messages.h:23:0,
                 from systemd/id128.c:23:
systemd/id128-constants.h:28:42: error: incompatible type for argument 3 of 'add_id'
 add_id(m, "SD_MESSAGE_MACHINE_STOP_STR", SD_MESSAGE_MACHINE_STOP_STR) JOINER
                                          ^
systemd/id128.c:101:12: note: expected 'sd_id128_t {aka union sd_id128}' but argument is of type 'char *'
 static int add_id(PyObject *module, const char* name, sd_id128_t id) {
            ^
In file included from /nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include/systemd/sd-messages.h:23:0,
                 from systemd/id128.c:23:
systemd/id128-constants.h:30:41: error: incompatible type for argument 3 of 'add_id'
 add_id(m, "SD_MESSAGE_TIME_CHANGE_STR", SD_MESSAGE_TIME_CHANGE_STR) JOINER
                                         ^
systemd/id128.c:101:12: note: expected 'sd_id128_t {aka union sd_id128}' but argument is of type 'char *'
 static int add_id(PyObject *module, const char* name, sd_id128_t id) {
            ^
In file included from /nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include/systemd/sd-messages.h:23:0,
                 from systemd/id128.c:23:
systemd/id128-constants.h:32:45: error: incompatible type for argument 3 of 'add_id'
 add_id(m, "SD_MESSAGE_TIMEZONE_CHANGE_STR", SD_MESSAGE_TIMEZONE_CHANGE_STR) JOINER
                                             ^
systemd/id128.c:101:12: note: expected 'sd_id128_t {aka union sd_id128}' but argument is of type 'char *'
 static int add_id(PyObject *module, const char* name, sd_id128_t id) {
            ^
In file included from /nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include/systemd/sd-messages.h:23:0,
                 from systemd/id128.c:23:
systemd/id128-constants.h:34:46: error: incompatible type for argument 3 of 'add_id'
 add_id(m, "SD_MESSAGE_STARTUP_FINISHED_STR", SD_MESSAGE_STARTUP_FINISHED_STR) JOINER
                                              ^
systemd/id128.c:101:12: note: expected 'sd_id128_t {aka union sd_id128}' but argument is of type 'char *'
 static int add_id(PyObject *module, const char* name, sd_id128_t id) {
            ^
In file included from /nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include/systemd/sd-messages.h:23:0,
                 from systemd/id128.c:23:
systemd/id128-constants.h:36:51: error: incompatible type for argument 3 of 'add_id'
 add_id(m, "SD_MESSAGE_USER_STARTUP_FINISHED_STR", SD_MESSAGE_USER_STARTUP_FINISHED_STR) JOINER
                                                   ^
systemd/id128.c:101:12: note: expected 'sd_id128_t {aka union sd_id128}' but argument is of type 'char *'
 static int add_id(PyObject *module, const char* name, sd_id128_t id) {
            ^
In file included from /nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include/systemd/sd-messages.h:23:0,
                 from systemd/id128.c:23:
systemd/id128-constants.h:38:41: error: incompatible type for argument 3 of 'add_id'
 add_id(m, "SD_MESSAGE_SLEEP_START_STR", SD_MESSAGE_SLEEP_START_STR) JOINER
                                         ^
systemd/id128.c:101:12: note: expected 'sd_id128_t {aka union sd_id128}' but argument is of type 'char *'
 static int add_id(PyObject *module, const char* name, sd_id128_t id) {
            ^
In file included from /nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include/systemd/sd-messages.h:23:0,
                 from systemd/id128.c:23:
systemd/id128-constants.h:40:40: error: incompatible type for argument 3 of 'add_id'
 add_id(m, "SD_MESSAGE_SLEEP_STOP_STR", SD_MESSAGE_SLEEP_STOP_STR) JOINER
                                        ^
systemd/id128.c:101:12: note: expected 'sd_id128_t {aka union sd_id128}' but argument is of type 'char *'
 static int add_id(PyObject *module, const char* name, sd_id128_t id) {
            ^
In file included from /nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include/systemd/sd-messages.h:23:0,
                 from systemd/id128.c:23:
systemd/id128-constants.h:42:38: error: incompatible type for argument 3 of 'add_id'
 add_id(m, "SD_MESSAGE_SHUTDOWN_STR", SD_MESSAGE_SHUTDOWN_STR) JOINER
                                      ^
systemd/id128.c:101:12: note: expected 'sd_id128_t {aka union sd_id128}' but argument is of type 'char *'
 static int add_id(PyObject *module, const char* name, sd_id128_t id) {
            ^
In file included from /nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include/systemd/sd-messages.h:23:0,
                 from systemd/id128.c:23:
systemd/id128-constants.h:44:43: error: incompatible type for argument 3 of 'add_id'
 add_id(m, "SD_MESSAGE_UNIT_STARTING_STR", SD_MESSAGE_UNIT_STARTING_STR) JOINER
                                           ^
systemd/id128.c:101:12: note: expected 'sd_id128_t {aka union sd_id128}' but argument is of type 'char *'
 static int add_id(PyObject *module, const char* name, sd_id128_t id) {
            ^
In file included from /nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include/systemd/sd-messages.h:23:0,
                 from systemd/id128.c:23:
systemd/id128-constants.h:46:42: error: incompatible type for argument 3 of 'add_id'
 add_id(m, "SD_MESSAGE_UNIT_STARTED_STR", SD_MESSAGE_UNIT_STARTED_STR) JOINER
                                          ^
systemd/id128.c:101:12: note: expected 'sd_id128_t {aka union sd_id128}' but argument is of type 'char *'
 static int add_id(PyObject *module, const char* name, sd_id128_t id) {
            ^
In file included from /nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include/systemd/sd-messages.h:23:0,
                 from systemd/id128.c:23:
systemd/id128-constants.h:48:43: error: incompatible type for argument 3 of 'add_id'
 add_id(m, "SD_MESSAGE_UNIT_STOPPING_STR", SD_MESSAGE_UNIT_STOPPING_STR) JOINER
                                           ^
systemd/id128.c:101:12: note: expected 'sd_id128_t {aka union sd_id128}' but argument is of type 'char *'
 static int add_id(PyObject *module, const char* name, sd_id128_t id) {
            ^
In file included from /nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include/systemd/sd-messages.h:23:0,
                 from systemd/id128.c:23:
systemd/id128-constants.h:50:42: error: incompatible type for argument 3 of 'add_id'
 add_id(m, "SD_MESSAGE_UNIT_STOPPED_STR", SD_MESSAGE_UNIT_STOPPED_STR) JOINER
                                          ^
systemd/id128.c:101:12: note: expected 'sd_id128_t {aka union sd_id128}' but argument is of type 'char *'
 static int add_id(PyObject *module, const char* name, sd_id128_t id) {
            ^
In file included from /nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include/systemd/sd-messages.h:23:0,
                 from systemd/id128.c:23:
systemd/id128-constants.h:52:41: error: incompatible type for argument 3 of 'add_id'
 add_id(m, "SD_MESSAGE_UNIT_FAILED_STR", SD_MESSAGE_UNIT_FAILED_STR) JOINER
                                         ^
systemd/id128.c:101:12: note: expected 'sd_id128_t {aka union sd_id128}' but argument is of type 'char *'
 static int add_id(PyObject *module, const char* name, sd_id128_t id) {
            ^
In file included from /nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include/systemd/sd-messages.h:23:0,
                 from systemd/id128.c:23:
systemd/id128-constants.h:54:44: error: incompatible type for argument 3 of 'add_id'
 add_id(m, "SD_MESSAGE_UNIT_RELOADING_STR", SD_MESSAGE_UNIT_RELOADING_STR) JOINER
                                            ^
systemd/id128.c:101:12: note: expected 'sd_id128_t {aka union sd_id128}' but argument is of type 'char *'
 static int add_id(PyObject *module, const char* name, sd_id128_t id) {
            ^
In file included from /nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include/systemd/sd-messages.h:23:0,
                 from systemd/id128.c:23:
systemd/id128-constants.h:56:43: error: incompatible type for argument 3 of 'add_id'
 add_id(m, "SD_MESSAGE_UNIT_RELOADED_STR", SD_MESSAGE_UNIT_RELOADED_STR) JOINER
                                           ^
systemd/id128.c:101:12: note: expected 'sd_id128_t {aka union sd_id128}' but argument is of type 'char *'
 static int add_id(PyObject *module, const char* name, sd_id128_t id) {
            ^
In file included from /nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include/systemd/sd-messages.h:23:0,
                 from systemd/id128.c:23:
systemd/id128-constants.h:58:42: error: incompatible type for argument 3 of 'add_id'
 add_id(m, "SD_MESSAGE_SPAWN_FAILED_STR", SD_MESSAGE_SPAWN_FAILED_STR) JOINER
                                          ^
systemd/id128.c:101:12: note: expected 'sd_id128_t {aka union sd_id128}' but argument is of type 'char *'
 static int add_id(PyObject *module, const char* name, sd_id128_t id) {
            ^
In file included from /nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include/systemd/sd-messages.h:23:0,
                 from systemd/id128.c:23:
systemd/id128-constants.h:60:51: error: incompatible type for argument 3 of 'add_id'
 add_id(m, "SD_MESSAGE_FORWARD_SYSLOG_MISSED_STR", SD_MESSAGE_FORWARD_SYSLOG_MISSED_STR) JOINER
                                                   ^
systemd/id128.c:101:12: note: expected 'sd_id128_t {aka union sd_id128}' but argument is of type 'char *'
 static int add_id(PyObject *module, const char* name, sd_id128_t id) {
            ^
In file included from /nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include/systemd/sd-messages.h:23:0,
                 from systemd/id128.c:23:
systemd/id128-constants.h:62:42: error: incompatible type for argument 3 of 'add_id'
 add_id(m, "SD_MESSAGE_OVERMOUNTING_STR", SD_MESSAGE_OVERMOUNTING_STR) JOINER
                                          ^
systemd/id128.c:101:12: note: expected 'sd_id128_t {aka union sd_id128}' but argument is of type 'char *'
 static int add_id(PyObject *module, const char* name, sd_id128_t id) {
            ^
In file included from /nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include/systemd/sd-messages.h:23:0,
                 from systemd/id128.c:23:
systemd/id128-constants.h:64:40: error: incompatible type for argument 3 of 'add_id'
 add_id(m, "SD_MESSAGE_LID_OPENED_STR", SD_MESSAGE_LID_OPENED_STR) JOINER
                                        ^
systemd/id128.c:101:12: note: expected 'sd_id128_t {aka union sd_id128}' but argument is of type 'char *'
 static int add_id(PyObject *module, const char* name, sd_id128_t id) {
            ^
In file included from /nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include/systemd/sd-messages.h:23:0,
                 from systemd/id128.c:23:
systemd/id128-constants.h:66:40: error: incompatible type for argument 3 of 'add_id'
 add_id(m, "SD_MESSAGE_LID_CLOSED_STR", SD_MESSAGE_LID_CLOSED_STR) JOINER
                                        ^
systemd/id128.c:101:12: note: expected 'sd_id128_t {aka union sd_id128}' but argument is of type 'char *'
 static int add_id(PyObject *module, const char* name, sd_id128_t id) {
            ^
In file included from /nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include/systemd/sd-messages.h:23:0,
                 from systemd/id128.c:23:
systemd/id128-constants.h:68:43: error: incompatible type for argument 3 of 'add_id'
 add_id(m, "SD_MESSAGE_SYSTEM_DOCKED_STR", SD_MESSAGE_SYSTEM_DOCKED_STR) JOINER
                                           ^
systemd/id128.c:101:12: note: expected 'sd_id128_t {aka union sd_id128}' but argument is of type 'char *'
 static int add_id(PyObject *module, const char* name, sd_id128_t id) {
            ^
In file included from /nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include/systemd/sd-messages.h:23:0,
                 from systemd/id128.c:23:
systemd/id128-constants.h:70:45: error: incompatible type for argument 3 of 'add_id'
 add_id(m, "SD_MESSAGE_SYSTEM_UNDOCKED_STR", SD_MESSAGE_SYSTEM_UNDOCKED_STR) JOINER
                                             ^
systemd/id128.c:101:12: note: expected 'sd_id128_t {aka union sd_id128}' but argument is of type 'char *'
 static int add_id(PyObject *module, const char* name, sd_id128_t id) {
            ^
In file included from /nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include/systemd/sd-messages.h:23:0,
                 from systemd/id128.c:23:
systemd/id128-constants.h:72:39: error: incompatible type for argument 3 of 'add_id'
 add_id(m, "SD_MESSAGE_POWER_KEY_STR", SD_MESSAGE_POWER_KEY_STR) JOINER
                                       ^
systemd/id128.c:101:12: note: expected 'sd_id128_t {aka union sd_id128}' but argument is of type 'char *'
 static int add_id(PyObject *module, const char* name, sd_id128_t id) {
            ^
In file included from /nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include/systemd/sd-messages.h:23:0,
                 from systemd/id128.c:23:
systemd/id128-constants.h:74:41: error: incompatible type for argument 3 of 'add_id'
 add_id(m, "SD_MESSAGE_SUSPEND_KEY_STR", SD_MESSAGE_SUSPEND_KEY_STR) JOINER
                                         ^
systemd/id128.c:101:12: note: expected 'sd_id128_t {aka union sd_id128}' but argument is of type 'char *'
 static int add_id(PyObject *module, const char* name, sd_id128_t id) {
            ^
In file included from /nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include/systemd/sd-messages.h:23:0,
                 from systemd/id128.c:23:
systemd/id128-constants.h:76:43: error: incompatible type for argument 3 of 'add_id'
 add_id(m, "SD_MESSAGE_HIBERNATE_KEY_STR", SD_MESSAGE_HIBERNATE_KEY_STR) JOINER
                                           ^
systemd/id128.c:101:12: note: expected 'sd_id128_t {aka union sd_id128}' but argument is of type 'char *'
 static int add_id(PyObject *module, const char* name, sd_id128_t id) {
            ^
In file included from /nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include/systemd/sd-messages.h:23:0,
                 from systemd/id128.c:23:
systemd/id128-constants.h:78:51: error: incompatible type for argument 3 of 'add_id'
 add_id(m, "SD_MESSAGE_INVALID_CONFIGURATION_STR", SD_MESSAGE_INVALID_CONFIGURATION_STR) JOINER
                                                   ^
systemd/id128.c:101:12: note: expected 'sd_id128_t {aka union sd_id128}' but argument is of type 'char *'
 static int add_id(PyObject *module, const char* name, sd_id128_t id) {
            ^
In file included from /nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include/systemd/sd-messages.h:23:0,
                 from systemd/id128.c:23:
systemd/id128-constants.h:80:44: error: incompatible type for argument 3 of 'add_id'
 add_id(m, "SD_MESSAGE_DNSSEC_FAILURE_STR", SD_MESSAGE_DNSSEC_FAILURE_STR) JOINER
                                            ^
systemd/id128.c:101:12: note: expected 'sd_id128_t {aka union sd_id128}' but argument is of type 'char *'
 static int add_id(PyObject *module, const char* name, sd_id128_t id) {
            ^
In file included from /nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include/systemd/sd-messages.h:23:0,
                 from systemd/id128.c:23:
systemd/id128-constants.h:82:57: error: incompatible type for argument 3 of 'add_id'
 add_id(m, "SD_MESSAGE_DNSSEC_TRUST_ANCHOR_REVOKED_STR", SD_MESSAGE_DNSSEC_TRUST_ANCHOR_REVOKED_STR) JOINER
                                                         ^
systemd/id128.c:101:12: note: expected 'sd_id128_t {aka union sd_id128}' but argument is of type 'char *'
 static int add_id(PyObject *module, const char* name, sd_id128_t id) {
            ^
In file included from /nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include/systemd/sd-messages.h:23:0,
                 from systemd/id128.c:23:
systemd/id128-constants.h:84:46: error: incompatible type for argument 3 of 'add_id'
 add_id(m, "SD_MESSAGE_DNSSEC_DOWNGRADE_STR", SD_MESSAGE_DNSSEC_DOWNGRADE_STR) JOINER
                                              ^
systemd/id128.c:101:12: note: expected 'sd_id128_t {aka union sd_id128}' but argument is of type 'char *'
 static int add_id(PyObject *module, const char* name, sd_id128_t id) {
            ^
error: command 'gcc' failed with exit status 1
builder for ‘/nix/store/c69q3ksfzgjf4hz54n92jhrj5crb6gfb-python2.7-python-systemd-231.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/8z0lhy3nsdf9yii9yfyfjmqwhd5yjcmi-fail2ban-0.9.6.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/s4hbs4cc9ak3lgm22zj3ni9pjhbcl7c3-unit-console-getty.service-disabled’
cannot build derivation ‘/nix/store/baxkxhsdp5q7d231m7f2nvhlp1fc3xpm-etc.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/1wyzh1s1pdqbllsbn7a1j6a52grzj2gw-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/wkh44ky10ama0517x55kxb28xmv73mcf-nixos-system-nixe.k4cg.org-17.09pre108553.0011f9065a.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/wkh44ky10ama0517x55kxb28xmv73mcf-nixos-system-nixe.k4cg.org-17.09pre108553.0011f9065a.drv’ failed
```

### Steps to reproduce

nixos-rebuild switch --upgrade on unstable channel

## Technical details

* System: NixOS 17.09pre107265.0afb6d789c (Hummingbird)
* Nix version: nix-env (Nix) 1.11.9
* Nixpkgs version: "17.09pre108553.0011f9065a"
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26530
