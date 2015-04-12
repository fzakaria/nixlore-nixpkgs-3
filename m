From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild fails with "xsltproc: cannot execute binary file: Exec format error" after last upgrade
Date: Sun, 12 Apr 2015 15:37:27 +0000
Message-ID: <7339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7339
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I just upgraded my system from `15.05pre58357.a869c83` to the last unstable channel version `nixos-15.05pre60707.4e51a46` and nixos-rebuild fails with:

**EDIT** log updated with `nixos-rebuild switch -j 1`

```
# nixos-rebuild switch -j 1
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/0162w9k30jw7y1xd0j4vd94axdfn02qs-unowinreg.dll.drv
  /nix/store/0a1sxpswy5rnympacl71jyvzdmpf3mdw-lp_solve_5.5.tar.gz.drv
  /nix/store/0miz7f2w3wd1qwcggx9gd29h2kn7c13c-libmwaw-0.3.1.tar.bz2.drv
  /nix/store/0z14xyb8fjdw5vrnls9vkwvknb8kpily-neon-0.29.5.tar.gz.drv
  /nix/store/196wqarifdj6zs1r60y1n48z3ryx450m-mythes-1.2.4.tar.gz.drv
  /nix/store/1czwr1hsmlsar5fqhn4jhkwzrc8596af-libodfgen-0.1.1.tar.bz2.drv
  /nix/store/1dr2i4imfy6j1zm30fr8508ajanhdk1y-libjpeg-turbo-1.3.1.tar.gz.drv
  /nix/store/l1h1dxsrq8vhrl5ldi39i7vny1zrkbxx-mkfontscale-1.1.2.drv
  /nix/store/fsnf9sh74nvg0aq5lrhxwsbghaydl1sa-mkfontdir-1.0.7.drv
  /nix/store/596m3fbajn481spf7kk6gldcifkifly7-startkde-0.1.drv
  /nix/store/38dq1d8himq2z6gid1jbfxxgicvbzljj-libfreehand-0.1.0.tar.bz2.drv
  /nix/store/3fd0cqccvz97crhmcr7jahmak254cc7c-source-sans-pro-2.010R-ro-1.065R-it.tar.gz.drv
  /nix/store/4cjg0l7m9bv07bsmrqgcpr9in5952mac-libwpg-0.3.0.tar.bz2.drv
  /nix/store/4gsxa8q2i409jg87l6gs161yp76ja5rs-nss-3.16.5-with-nspr-4.10.6.tar.gz.drv
  /nix/store/4ki7afp5wl6kak5dr8z8ln38snzvr8nf-swingExSrc.zip.drv
  /nix/store/4kvdqnxfaw03kpqg024f6wm0h1x0fap4-libgltf-0.0.2.tar.bz2.drv
  /nix/store/4w5brdcs6x97j617y36yl01nmmfllysj-libwpd-0.10.0.tar.bz2.drv
  /nix/store/6xkbw8lrij3kgkbn9j0djnz146vswf05-libxml-1.1.7.zip.drv
  /nix/store/7dja752z1na716mwmxfiilc42lgcnsvn-mariadb_client-2.0.0-src.tar.gz.drv
  /nix/store/8s16l9zjnvk0chw2qyrwphb8dbfcjdhx-lcms2-2.6.tar.gz.drv
  /nix/store/8s215lz5amsqc4l22rv6ys8j1lqdbyw5-serf-1.2.1.tar.bz2.drv
  /nix/store/8xk00p1s1njvlr6lvxm3p4hsa2cq76s9-xmlsec1-1.2.14.tar.gz.drv
  /nix/store/93djb7crjhbwzkhxp3ggi13qgcpfpyaa-jpegsrc.v9a.tar.gz.drv
  /nix/store/96v4fhwp2w1q40vgmz9zm99lgk5q5ag9-rasqal-0.9.30.tar.gz.drv
  /nix/store/9frbmbyrny9qbk4zpjb13yj27gzkfyic-postgresql-9.2.1.tar.bz2.drv
  /nix/store/9kpijrvdlcw92z0r3r5d885ggdr80840-mdds_0.11.2.tar.bz2.drv
  /nix/store/9sckqsf77w61gxm591d35srrrbmpskfk-poppler-0.26.4.tar.gz.drv
  /nix/store/acbf018hranrhsik5qy8yhnnscb835ym-libexttextcat-3.4.4.tar.bz2.drv
  /nix/store/b7l9id0kvi6x7khkjp1j2v8qcaikqk6s-liblayout-0.2.10.zip.drv
  /nix/store/bmiy6z1cg1b0rgczl67izjajd5cw9i8a-libpagemaker-0.0.2.tar.bz2.drv
  /nix/store/c46m2r3b8r80m95hb62dn75flih0gyp3-libmspack-0.4alpha.tar.gz.drv
  /nix/store/brd98v0fk537bwzs9cypak7bnfqyqc9v-libmspack-0.4alpha.drv
  /nix/store/bv9jjhaiamh3dy70b9qprak6kmh6vjxp-libeot-0.01.tar.bz2.drv
  /nix/store/c5kwg8blddsnan23bqy4q6gvpn979p6z-hyphen-2.8.8.tar.gz.drv
  /nix/store/cj79shwsqz2rdykvds0rwqmc9nx9vir2-libformula-1.1.7.zip.drv
  /nix/store/cvcbrha6z532kajyrnsk7ch9myi31mvx-xsltml_2.1.2.zip.drv
  /nix/store/drrk8qcps45i34xml96wsya21xj8xsmy-rhino1_5R5.zip.drv
  /nix/store/f3vj24dflwgj3kplymlchg8lni25hgwh-liberation-fonts-ttf-2.00.1.tar.gz.drv
  /nix/store/fawpr0j3iis5iabipsm5d5k04ia76gxn-icu4c-53_1-src.tgz.drv
  /nix/store/flf8iwxrrzcjxl0jikdlxy7kl7gyh90r-libmspub-0.1.2.tar.bz2.drv
  /nix/store/ghpaxby8iwm9xgzbn0nl8zk3flhva945-libbase-1.1.6.zip.drv
  /nix/store/30nmrxdnnchnibygnb1g254rrfisv1bj-zip30.tgz.drv
  /nix/store/gjwqr5vj9brpf77wqwx9zq0z1zl5d0rg-zip-3.0.drv
  /nix/store/gmv1vxzyg4b17a0qjda8icmw7nra82nl-libreoffice-translations-4.4.2.2.tar.xz.drv
  /nix/store/hfhszhkbjrjs530x5c81jwzmgxpb3ayh-mysql-connector-c++-1.1.4.tar.gz.drv
  /nix/store/a3552aml2c4wvnfqcdzhva562crrrkcw-libpthread-stubs-0.3.tar.bz2.drv
  /nix/store/hg32kfmzzm5i20d01a7kwh63xlrd37w2-libpthread-stubs-0.3.drv
  /nix/store/il3llblvcrrb2dndfnszcm01qwnp9ffz-liberation-fonts-ttf-1.07.4.tar.gz.drv
  /nix/store/j359na3yq8mzzac5xyxqlisgj55vphk0-libgltf-0.0.0.tar.bz2.drv
  /nix/store/j468r8bj8s3p3il063kxaghbaxbp1wfb-librepository-1.1.6.zip.drv
  /nix/store/jf9wypp9n6bcwdsflbm400a7fxz47j61-sablotron-1.0.3.drv
  /nix/store/jr48rghfa0pmsn9v53sl234bwj3g43v5-source-code-font-1.009.tar.gz.drv
  /nix/store/k1a859s4wjxvcgz814plldnxnc1xj32w-libe-book-0.1.2.tar.bz2.drv
  /nix/store/k94yibsvhp6qkhg93rrqwq50aad1zvkn-openssl-1.0.1j.tar.gz.drv
  /nix/store/kbn4kjaify3za4skcv24gk17bgk2v3hl-language-subtag-registry-2014-12-03.tar.bz2.drv
  /nix/store/l3ha7k8a8z9j6y3c0j2r57k8v8kflgvn-sacjava-1.3.zip.drv
  /nix/store/l3mqw5zz9kak5sa2jp3rzdh9rlrph56y-pt-serif-font-1.0000W.tar.gz.drv
  /nix/store/lbc839c6rrrigiq1f1d4ws0dasdyz58a-libwps-0.3.1.tar.bz2.drv
  /nix/store/ljfppjajprxm13dc78nzg6sjcvbx77qh-vigra1.6.0.tar.gz.drv
  /nix/store/lnpyj5bd5awcw5kpjd0pwjcymjq7dw2j-perl-Archive-Zip-1.16.drv
  /nix/store/manxch7wilvi8mgl7517jlgqs81zfgij-libcdr-0.1.1.tar.bz2.drv
  /nix/store/n3sr4s9hzbhkl8wlh5nai13v2zp47649-ucpp-1.3.2.tar.gz.drv
  /nix/store/n62sk41sl3jlmp3hkf8cbjbl8fsr2g59-libatomic_ops-7_2d.zip.drv
  /nix/store/nfh9xyiwyavhsa0yv4w8lixgm31b2hy2-pixman-0.24.4.tar.bz2.drv
  /nix/store/p4b22576xq4dva1gs5viqjrylsnl7rdc-open-sans-font-ttf-1.10.tar.gz.drv
  /nix/store/pdzqrby6ykn7qj33wdg9ycdifffdzg1g-librevenge-0.0.2.tar.bz2.drv
  /nix/store/qy2x61fljxy76jmf541p2yzf4qs3z6bn-libreoffice-help-4.4.2.2.tar.xz.drv
  /nix/store/r8flvkryabid8qml4mpzj3b0p1lhv4hr-libreoffice-4.4.2.2.tar.xz.drv
  /nix/store/r8jcwia81m15vshsblfgvbzqhn8ln186-liborcus-0.7.0.tar.bz2.drv
  /nix/store/rr0camrjm5zcl460ra7fxfkfw8shrzla-libxslt-1.1.28.tar.gz.drv
  /nix/store/s4ybzxj0v1q1r3gbfbzrjkxgcaw539y7-libserializer-1.1.6.zip.drv
  /nix/store/s6s8adkqq787s6vp1azxfizlbyx9ax5x-libcmis-0.5.0.tar.gz.drv
  /nix/store/sbyayf1vx90bsqm28hvkkg56r4sv4n04-liblangtag-0.5.1.tar.bz2.drv
  /nix/store/svwxr6p47ngdsa0r2b3z9aisbf1czzw5-openldap-2.4.31.tgz.drv
  /nix/store/v6fj89gq4xw5b57kh312wnb94csfr5gj-libvisio-0.1.1.tar.bz2.drv
  /nix/store/vyg0px8wvk5n2vsh1xax5mjc60mhp1jw-raptor2-2.0.9.tar.gz.drv
  /nix/store/wv3rj1l4pwk7wr3c3c7ajj6yc2hwnd90-zlib-1.2.8.tar.gz.drv
  /nix/store/wxr3xpgnvkk390ayi1ck0qy598gshd05-libfonts-1.1.6.zip.drv
  /nix/store/x1lwbp32mlbqbia4x2y86q8h564k6zxw-libabw-0.1.1.tar.bz2.drv
  /nix/store/x7rw1vqc2psakwbg5kajh80pabbn32ad-libetonyek-0.1.1.tar.bz2.drv
  /nix/store/xb2vyk97gys18441mfsvyyg4iwq6rcqw-libpng-1.5.18.tar.gz.drv
  /nix/store/xb3p22msihilk7iv47g34hszhkk9cww3-hsqldb_1_8_0.zip.drv
  /nix/store/yddd5x1xkivx25m1js0ldmf7mfccaz89-libxml2-2.9.1.tar.gz.drv
  /nix/store/yk5xpll8ayhbbqm4bk5ln780bq2c3kwv-libloader-1.1.6.zip.drv
  /nix/store/zp6hf81gs848gg1n0gb7p4k0ghjix3gc-redland-1.0.16.tar.gz.drv
  /nix/store/7mway2np4nd9w418ycmdhng24bj9dybs-libreoffice-4.4.2.2.drv
  /nix/store/81pg1wbxk2nkk206cfw8z13pyfcd25yq-X11-fonts-builder.drv
  /nix/store/kkimfl424fpw14nzw1akpich7fy5blj7-X11-fonts.drv
  /nix/store/chpijnrx2iyynhlb2zyvr9gl8757wvzy-system-path.drv
  /nix/store/q205zpkpx36kvszxr9p0i73ri8v0a7lc-system-crontab.drv
  /nix/store/243rancz87lsdrh9fh25855g0akaxpgj-unit-script.drv
  /nix/store/4bwrxfnki5zn3jd0ncjkq873jf0ffw3l-kernel-modules-shrunk.drv
  /nix/store/cyqbmhbsh891zjpc9npijma20f5r8qxx-runtime-deps.drv
  /nix/store/4vdi24gq9cflhblpi2vmifpg06kk5fxl-nix.conf.drv
  /nix/store/nsrcg8npx52k6n8vfqrkw4lhl11brlwc-media-player-info-22.tar.gz.drv
  /nix/store/l8sykv8cv3zypbnyv32myd6c1m3fz94m-media-player-info-22.drv
  /nix/store/5axgxcm8qkjwmxxmba8zb1pplhm9447w-udev-rules.drv
  /nix/store/g9qzybkprjcx76mwhpjsj6w6b1966p1h-extra-utils.drv
  /nix/store/mdxhfpwibijylfz4g3zjs4mb7ibj0370-udev-rules.drv
  /nix/store/a7w09dd7323d7pkxg3sqyj0jwxddrbz8-stage-1-init.sh.drv
  /nix/store/7zl7sqkmfrdxsrinc9vnsy7v1i59f5df-initrd.drv
  /nix/store/ry6ch271il1pgfgy6dgac0nw3al1jd5n-vaapi-drivers.drv
  /nix/store/89l917qldps8rv5hsx2g8f4q2i02nl8k-xsession.drv
  /nix/store/bp15yxc3cwpbx8vaqfk8rds29n5ianlp-dbus-conf.drv
  /nix/store/v4dls738g6ivjq6sm6jx51gqp61hsxy2-unit-nix-daemon.service.drv
  /nix/store/ij422cf33ay4bk1pq0mjhwqr2cmjcs8q-xserver.conf.drv
  /nix/store/jqi365qkp705ibwgm2mdsnkggrafhq28-desktops.drv
  /nix/store/gq89j2y4pbri0k3nsa7y5888f42jh973-kdmrc.drv
  /nix/store/bd6j3xq2lpkyx6wxh0pc3s7xn2c1amjs-unit-script.drv
  /nix/store/vg9h15i1h1cgnddk1cgm2kxcabnmzspa-unit-display-manager.service.drv
  /nix/store/w5pxwgmbb7353nrcjzbpirxb7p1jj8ic-unit-polkit.service.drv
  /nix/store/wcz3x6aqpvjz71qfy75chdy5avkwgbjh-unit-cron.service.drv
  /nix/store/zyhgwhki416kh1zz3y4qj4spck6ndfrh-system-units.drv
  /nix/store/8lxkvqgs2fd75xnad17v3cz6s4nihx2a-etc.drv
  /nix/store/94aqfnl3ycijmf1pcviw8lp1c55pfdbp-nixos-15.05pre60707.4e51a46.drv
building path(s) ‘/nix/store/0kb65dbl6sia3vmcgv0qyx3x0ni2sx6c-hsqldb_1_8_0.zip’

trying http://dev-www.libreoffice.org/src/17410483b5b5f267aa18b7e00b65e6e0-hsqldb_1_8_0.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0 3436k    0 15365    0     0  53823      0  0:01:05 --:--:--  0:01:05 53723
 22 3436k   22  776k    0     0   613k      0  0:00:05  0:00:01  0:00:04  613k
 46 3436k   46 1594k    0     0   704k      0  0:00:04  0:00:02  0:00:02  703k
 70 3436k   70 2412k    0     0   739k      0  0:00:04  0:00:03  0:00:01  738k
 94 3436k   94 3230k    0     0   757k      0  0:00:04  0:00:04 --:--:--  757k
100 3436k  100 3436k    0     0   761k      0  0:00:04  0:00:04 --:--:--  808k
building path(s) ‘/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils’
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/[' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/['
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/[[' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/[['
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/acpid' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/acpid'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/add-shell' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/add-shell'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/addgroup' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/addgroup'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/adduser' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/adduser'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/adjtimex' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/adjtimex'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/arp' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/arp'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/arping' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/arping'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/ash' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ash'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/awk' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/awk'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/base64' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/base64'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/basename' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/basename'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/beep' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/beep'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/blkid' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/blkid'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/blockdev' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/blockdev'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/bootchartd' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/bootchartd'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/brctl' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/brctl'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/bunzip2' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/bunzip2'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/busybox' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/busybox'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/bzcat' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/bzcat'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/bzip2' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/bzip2'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/cal' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/cal'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/cat' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/cat'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/catv' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/catv'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/chat' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/chat'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/chattr' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/chattr'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/chgrp' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/chgrp'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/chmod' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/chmod'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/chown' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/chown'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/chpasswd' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/chpasswd'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/chpst' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/chpst'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/chroot' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/chroot'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/chrt' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/chrt'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/chvt' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/chvt'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/cksum' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/cksum'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/clear' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/clear'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/cmp' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/cmp'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/comm' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/comm'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/conspy' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/conspy'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/cp' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/cp'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/cpio' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/cpio'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/crond' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/crond'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/crontab' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/crontab'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/cryptpw' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/cryptpw'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/cttyhack' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/cttyhack'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/cut' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/cut'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/date' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/date'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/dc' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/dc'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/dd' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/dd'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/deallocvt' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/deallocvt'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/delgroup' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/delgroup'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/deluser' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/deluser'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/depmod' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/depmod'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/devmem' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/devmem'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/df' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/df'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/dhcprelay' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/dhcprelay'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/diff' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/diff'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/dirname' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/dirname'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/dmesg' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/dmesg'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/dnsd' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/dnsd'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/dnsdomainname' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/dnsdomainname'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/dos2unix' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/dos2unix'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/du' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/du'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/dumpkmap' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/dumpkmap'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/dumpleases' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/dumpleases'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/echo' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/echo'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/ed' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ed'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/egrep' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/egrep'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/eject' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/eject'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/env' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/env'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/envdir' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/envdir'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/envuidgid' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/envuidgid'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/ether-wake' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ether-wake'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/expand' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/expand'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/expr' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/expr'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/fakeidentd' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/fakeidentd'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/false' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/false'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/fbset' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/fbset'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/fbsplash' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/fbsplash'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/fdflush' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/fdflush'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/fdformat' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/fdformat'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/fdisk' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/fdisk'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/fgconsole' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/fgconsole'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/fgrep' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/fgrep'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/find' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/find'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/findfs' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/findfs'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/flock' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/flock'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/fold' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/fold'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/free' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/free'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/freeramdisk' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/freeramdisk'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/fsck' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/fsck'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/fsck.minix' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/fsck.minix'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/fstrim' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/fstrim'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/fsync' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/fsync'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/ftpd' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ftpd'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/ftpget' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ftpget'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/ftpput' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ftpput'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/fuser' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/fuser'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/getopt' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/getopt'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/getty' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/getty'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/grep' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/grep'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/groups' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/groups'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/gunzip' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/gunzip'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/gzip' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/gzip'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/halt' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/halt'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/hd' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/hd'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/hdparm' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/hdparm'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/head' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/head'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/hexdump' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/hexdump'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/hostid' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/hostid'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/hostname' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/hostname'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/httpd' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/httpd'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/hush' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/hush'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/hwclock' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/hwclock'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/id' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/id'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/ifconfig' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ifconfig'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/ifdown' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ifdown'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/ifenslave' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ifenslave'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/ifplugd' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ifplugd'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/ifup' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ifup'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/inetd' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/inetd'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/init' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/init'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/insmod' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/insmod'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/install' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/install'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/ionice' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ionice'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/iostat' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/iostat'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/ip' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ip'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/ipaddr' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ipaddr'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/ipcalc' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ipcalc'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/ipcrm' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ipcrm'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/ipcs' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ipcs'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/iplink' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/iplink'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/iproute' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/iproute'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/iprule' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/iprule'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/iptunnel' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/iptunnel'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/kbd_mode' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/kbd_mode'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/kill' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/kill'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/killall' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/killall'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/killall5' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/killall5'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/klogd' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/klogd'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/last' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/last'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/less' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/less'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/linux32' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/linux32'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/linux64' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/linux64'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/ln' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ln'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/loadfont' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/loadfont'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/loadkmap' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/loadkmap'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/logger' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/logger'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/login' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/login'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/logname' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/logname'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/logread' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/logread'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/losetup' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/losetup'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/lpd' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/lpd'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/lpq' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/lpq'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/lpr' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/lpr'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/ls' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ls'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/lsattr' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/lsattr'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/lsmod' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/lsmod'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/lsof' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/lsof'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/lspci' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/lspci'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/lsusb' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/lsusb'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/lzcat' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/lzcat'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/lzma' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/lzma'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/lzop' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/lzop'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/lzopcat' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/lzopcat'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/makedevs' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/makedevs'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/makemime' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/makemime'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/man' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/man'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/md5sum' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/md5sum'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/mdev' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/mdev'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/mesg' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/mesg'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/microcom' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/microcom'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/mkdir' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/mkdir'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/mkdosfs' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/mkdosfs'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/mke2fs' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/mke2fs'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/mkfifo' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/mkfifo'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/mkfs.ext2' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/mkfs.ext2'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/mkfs.minix' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/mkfs.minix'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/mkfs.vfat' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/mkfs.vfat'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/mknod' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/mknod'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/mkpasswd' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/mkpasswd'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/mkswap' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/mkswap'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/mktemp' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/mktemp'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/modinfo' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/modinfo'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/modprobe' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/modprobe'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/more' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/more'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/mount' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/mount'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/mountpoint' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/mountpoint'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/mpstat' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/mpstat'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/mt' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/mt'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/mv' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/mv'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/nameif' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/nameif'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/nanddump' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/nanddump'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/nandwrite' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/nandwrite'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/nbd-client' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/nbd-client'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/nc' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/nc'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/netstat' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/netstat'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/nice' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/nice'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/nmeter' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/nmeter'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/nohup' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/nohup'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/nslookup' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/nslookup'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/ntpd' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ntpd'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/od' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/od'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/openvt' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/openvt'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/passwd' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/passwd'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/patch' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/patch'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/pgrep' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/pgrep'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/pidof' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/pidof'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/ping' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ping'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/ping6' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ping6'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/pipe_progress' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/pipe_progress'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/pivot_root' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/pivot_root'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/pkill' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/pkill'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/pmap' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/pmap'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/popmaildir' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/popmaildir'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/poweroff' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/poweroff'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/powertop' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/powertop'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/printenv' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/printenv'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/printf' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/printf'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/ps' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ps'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/pscan' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/pscan'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/pstree' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/pstree'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/pwd' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/pwd'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/pwdx' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/pwdx'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/raidautorun' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/raidautorun'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/rdate' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/rdate'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/rdev' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/rdev'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/readahead' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/readahead'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/readlink' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/readlink'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/readprofile' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/readprofile'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/realpath' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/realpath'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/reboot' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/reboot'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/reformime' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/reformime'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/remove-shell' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/remove-shell'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/renice' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/renice'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/reset' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/reset'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/resize' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/resize'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/rev' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/rev'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/rm' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/rm'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/rmdir' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/rmdir'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/rmmod' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/rmmod'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/route' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/route'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/rpm' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/rpm'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/rpm2cpio' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/rpm2cpio'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/rtcwake' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/rtcwake'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/run-parts' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/run-parts'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/runlevel' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/runlevel'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/runsv' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/runsv'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/runsvdir' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/runsvdir'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/rx' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/rx'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/script' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/script'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/scriptreplay' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/scriptreplay'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/sed' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/sed'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/sendmail' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/sendmail'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/seq' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/seq'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/setarch' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/setarch'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/setconsole' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/setconsole'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/setfont' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/setfont'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/setkeycodes' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/setkeycodes'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/setlogcons' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/setlogcons'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/setserial' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/setserial'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/setsid' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/setsid'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/setuidgid' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/setuidgid'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/sh' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/sh'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/sha1sum' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/sha1sum'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/sha256sum' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/sha256sum'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/sha3sum' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/sha3sum'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/sha512sum' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/sha512sum'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/showkey' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/showkey'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/slattach' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/slattach'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/sleep' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/sleep'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/smemcap' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/smemcap'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/softlimit' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/softlimit'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/sort' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/sort'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/split' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/split'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/start-stop-daemon' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/start-stop-daemon'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/stat' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/stat'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/strings' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/strings'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/stty' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/stty'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/su' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/su'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/sulogin' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/sulogin'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/sum' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/sum'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/sv' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/sv'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/svlogd' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/svlogd'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/swapoff' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/swapoff'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/swapon' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/swapon'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/switch_root' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/switch_root'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/sync' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/sync'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/sysctl' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/sysctl'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/syslogd' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/syslogd'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/tac' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/tac'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/tail' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/tail'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/tar' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/tar'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/tcpsvd' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/tcpsvd'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/tee' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/tee'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/telnet' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/telnet'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/telnetd' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/telnetd'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/test' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/test'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/tftp' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/tftp'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/tftpd' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/tftpd'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/time' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/time'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/timeout' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/timeout'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/top' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/top'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/touch' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/touch'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/tr' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/tr'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/traceroute' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/traceroute'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/traceroute6' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/traceroute6'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/true' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/true'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/tty' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/tty'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/ttysize' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ttysize'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/tunctl' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/tunctl'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/ubiattach' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ubiattach'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/ubidetach' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ubidetach'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/ubimkvol' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ubimkvol'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/ubirmvol' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ubirmvol'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/ubirsvol' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ubirsvol'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/ubiupdatevol' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ubiupdatevol'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/udhcpc' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/udhcpc'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/udhcpd' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/udhcpd'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/udpsvd' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/udpsvd'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/umount' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/umount'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/uname' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/uname'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/unexpand' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/unexpand'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/uniq' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/uniq'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/unix2dos' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/unix2dos'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/unlzma' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/unlzma'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/unlzop' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/unlzop'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/unxz' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/unxz'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/unzip' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/unzip'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/uptime' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/uptime'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/users' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/users'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/usleep' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/usleep'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/uudecode' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/uudecode'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/uuencode' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/uuencode'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/vconfig' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/vconfig'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/vi' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/vi'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/vlock' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/vlock'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/volname' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/volname'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/wall' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/wall'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/watch' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/watch'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/watchdog' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/watchdog'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/wc' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/wc'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/wget' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/wget'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/which' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/which'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/who' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/who'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/whoami' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/whoami'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/whois' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/whois'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/xargs' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/xargs'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/xz' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/xz'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/xzcat' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/xzcat'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/yes' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/yes'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/zcat' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/zcat'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/sbin/zcip' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/zcip'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/[' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/['
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/[[' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/[['
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/acpid' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/acpid'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/add-shell' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/add-shell'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/addgroup' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/addgroup'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/adduser' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/adduser'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/adjtimex' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/adjtimex'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/arp' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/arp'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/arping' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/arping'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/ash' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ash'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/awk' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/awk'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/base64' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/base64'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/basename' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/basename'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/beep' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/beep'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/blkid' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/blkid'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/blockdev' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/blockdev'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/bootchartd' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/bootchartd'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/brctl' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/brctl'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/bunzip2' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/bunzip2'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/busybox' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/busybox'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/bzcat' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/bzcat'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/bzip2' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/bzip2'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/cal' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/cal'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/cat' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/cat'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/catv' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/catv'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/chat' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/chat'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/chattr' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/chattr'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/chgrp' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/chgrp'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/chmod' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/chmod'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/chown' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/chown'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/chpasswd' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/chpasswd'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/chpst' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/chpst'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/chroot' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/chroot'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/chrt' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/chrt'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/chvt' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/chvt'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/cksum' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/cksum'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/clear' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/clear'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/cmp' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/cmp'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/comm' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/comm'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/conspy' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/conspy'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/cp' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/cp'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/cpio' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/cpio'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/crond' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/crond'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/crontab' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/crontab'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/cryptpw' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/cryptpw'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/cttyhack' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/cttyhack'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/cut' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/cut'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/date' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/date'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/dc' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/dc'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/dd' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/dd'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/deallocvt' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/deallocvt'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/delgroup' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/delgroup'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/deluser' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/deluser'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/depmod' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/depmod'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/devmem' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/devmem'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/df' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/df'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/dhcprelay' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/dhcprelay'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/diff' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/diff'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/dirname' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/dirname'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/dmesg' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/dmesg'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/dnsd' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/dnsd'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/dnsdomainname' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/dnsdomainname'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/dos2unix' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/dos2unix'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/du' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/du'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/dumpkmap' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/dumpkmap'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/dumpleases' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/dumpleases'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/echo' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/echo'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/ed' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ed'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/egrep' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/egrep'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/eject' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/eject'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/env' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/env'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/envdir' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/envdir'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/envuidgid' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/envuidgid'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/ether-wake' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ether-wake'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/expand' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/expand'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/expr' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/expr'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/fakeidentd' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/fakeidentd'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/false' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/false'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/fbset' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/fbset'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/fbsplash' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/fbsplash'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/fdflush' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/fdflush'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/fdformat' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/fdformat'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/fdisk' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/fdisk'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/fgconsole' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/fgconsole'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/fgrep' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/fgrep'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/find' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/find'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/findfs' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/findfs'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/flock' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/flock'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/fold' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/fold'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/free' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/free'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/freeramdisk' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/freeramdisk'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/fsck' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/fsck'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/fsck.minix' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/fsck.minix'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/fstrim' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/fstrim'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/fsync' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/fsync'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/ftpd' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ftpd'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/ftpget' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ftpget'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/ftpput' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ftpput'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/fuser' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/fuser'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/getopt' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/getopt'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/getty' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/getty'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/grep' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/grep'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/groups' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/groups'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/gunzip' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/gunzip'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/gzip' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/gzip'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/halt' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/halt'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/hd' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/hd'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/hdparm' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/hdparm'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/head' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/head'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/hexdump' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/hexdump'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/hostid' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/hostid'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/hostname' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/hostname'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/httpd' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/httpd'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/hush' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/hush'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/hwclock' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/hwclock'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/id' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/id'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/ifconfig' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ifconfig'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/ifdown' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ifdown'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/ifenslave' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ifenslave'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/ifplugd' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ifplugd'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/ifup' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ifup'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/inetd' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/inetd'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/init' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/init'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/insmod' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/insmod'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/install' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/install'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/ionice' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ionice'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/iostat' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/iostat'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/ip' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ip'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/ipaddr' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ipaddr'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/ipcalc' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ipcalc'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/ipcrm' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ipcrm'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/ipcs' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ipcs'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/iplink' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/iplink'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/iproute' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/iproute'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/iprule' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/iprule'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/iptunnel' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/iptunnel'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/kbd_mode' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/kbd_mode'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/kill' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/kill'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/killall' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/killall'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/killall5' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/killall5'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/klogd' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/klogd'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/last' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/last'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/less' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/less'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/linux32' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/linux32'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/linux64' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/linux64'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/ln' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ln'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/loadfont' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/loadfont'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/loadkmap' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/loadkmap'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/logger' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/logger'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/login' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/login'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/logname' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/logname'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/logread' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/logread'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/losetup' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/losetup'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/lpd' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/lpd'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/lpq' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/lpq'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/lpr' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/lpr'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/ls' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ls'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/lsattr' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/lsattr'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/lsmod' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/lsmod'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/lsof' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/lsof'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/lspci' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/lspci'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/lsusb' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/lsusb'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/lzcat' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/lzcat'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/lzma' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/lzma'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/lzop' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/lzop'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/lzopcat' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/lzopcat'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/makedevs' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/makedevs'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/makemime' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/makemime'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/man' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/man'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/md5sum' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/md5sum'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/mdev' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/mdev'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/mesg' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/mesg'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/microcom' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/microcom'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/mkdir' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/mkdir'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/mkdosfs' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/mkdosfs'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/mke2fs' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/mke2fs'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/mkfifo' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/mkfifo'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/mkfs.ext2' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/mkfs.ext2'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/mkfs.minix' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/mkfs.minix'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/mkfs.vfat' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/mkfs.vfat'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/mknod' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/mknod'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/mkpasswd' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/mkpasswd'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/mkswap' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/mkswap'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/mktemp' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/mktemp'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/modinfo' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/modinfo'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/modprobe' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/modprobe'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/more' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/more'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/mount' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/mount'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/mountpoint' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/mountpoint'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/mpstat' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/mpstat'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/mt' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/mt'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/mv' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/mv'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/nameif' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/nameif'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/nanddump' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/nanddump'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/nandwrite' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/nandwrite'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/nbd-client' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/nbd-client'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/nc' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/nc'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/netstat' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/netstat'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/nice' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/nice'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/nmeter' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/nmeter'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/nohup' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/nohup'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/nslookup' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/nslookup'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/ntpd' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ntpd'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/od' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/od'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/openvt' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/openvt'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/passwd' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/passwd'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/patch' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/patch'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/pgrep' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/pgrep'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/pidof' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/pidof'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/ping' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ping'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/ping6' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ping6'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/pipe_progress' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/pipe_progress'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/pivot_root' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/pivot_root'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/pkill' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/pkill'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/pmap' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/pmap'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/popmaildir' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/popmaildir'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/poweroff' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/poweroff'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/powertop' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/powertop'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/printenv' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/printenv'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/printf' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/printf'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/ps' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ps'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/pscan' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/pscan'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/pstree' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/pstree'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/pwd' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/pwd'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/pwdx' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/pwdx'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/raidautorun' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/raidautorun'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/rdate' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/rdate'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/rdev' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/rdev'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/readahead' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/readahead'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/readlink' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/readlink'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/readprofile' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/readprofile'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/realpath' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/realpath'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/reboot' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/reboot'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/reformime' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/reformime'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/remove-shell' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/remove-shell'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/renice' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/renice'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/reset' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/reset'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/resize' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/resize'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/rev' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/rev'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/rm' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/rm'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/rmdir' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/rmdir'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/rmmod' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/rmmod'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/route' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/route'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/rpm' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/rpm'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/rpm2cpio' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/rpm2cpio'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/rtcwake' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/rtcwake'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/run-parts' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/run-parts'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/runlevel' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/runlevel'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/runsv' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/runsv'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/runsvdir' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/runsvdir'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/rx' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/rx'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/script' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/script'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/scriptreplay' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/scriptreplay'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/sed' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/sed'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/sendmail' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/sendmail'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/seq' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/seq'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/setarch' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/setarch'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/setconsole' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/setconsole'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/setfont' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/setfont'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/setkeycodes' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/setkeycodes'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/setlogcons' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/setlogcons'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/setserial' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/setserial'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/setsid' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/setsid'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/setuidgid' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/setuidgid'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/sh' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/sh'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/sha1sum' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/sha1sum'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/sha256sum' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/sha256sum'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/sha3sum' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/sha3sum'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/sha512sum' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/sha512sum'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/showkey' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/showkey'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/slattach' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/slattach'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/sleep' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/sleep'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/smemcap' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/smemcap'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/softlimit' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/softlimit'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/sort' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/sort'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/split' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/split'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/start-stop-daemon' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/start-stop-daemon'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/stat' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/stat'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/strings' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/strings'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/stty' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/stty'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/su' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/su'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/sulogin' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/sulogin'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/sum' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/sum'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/sv' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/sv'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/svlogd' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/svlogd'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/swapoff' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/swapoff'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/swapon' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/swapon'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/switch_root' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/switch_root'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/sync' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/sync'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/sysctl' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/sysctl'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/syslogd' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/syslogd'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/tac' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/tac'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/tail' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/tail'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/tar' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/tar'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/tcpsvd' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/tcpsvd'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/tee' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/tee'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/telnet' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/telnet'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/telnetd' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/telnetd'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/test' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/test'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/tftp' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/tftp'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/tftpd' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/tftpd'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/time' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/time'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/timeout' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/timeout'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/top' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/top'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/touch' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/touch'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/tr' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/tr'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/traceroute' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/traceroute'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/traceroute6' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/traceroute6'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/true' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/true'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/tty' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/tty'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/ttysize' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ttysize'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/tunctl' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/tunctl'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/ubiattach' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ubiattach'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/ubidetach' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ubidetach'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/ubimkvol' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ubimkvol'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/ubirmvol' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ubirmvol'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/ubirsvol' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ubirsvol'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/ubiupdatevol' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ubiupdatevol'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/udhcpc' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/udhcpc'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/udhcpd' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/udhcpd'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/udpsvd' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/udpsvd'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/umount' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/umount'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/uname' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/uname'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/unexpand' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/unexpand'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/uniq' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/uniq'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/unix2dos' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/unix2dos'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/unlzma' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/unlzma'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/unlzop' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/unlzop'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/unxz' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/unxz'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/unzip' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/unzip'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/uptime' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/uptime'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/users' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/users'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/usleep' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/usleep'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/uudecode' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/uudecode'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/uuencode' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/uuencode'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/vconfig' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/vconfig'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/vi' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/vi'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/vlock' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/vlock'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/volname' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/volname'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/wall' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/wall'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/watch' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/watch'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/watchdog' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/watchdog'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/wc' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/wc'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/wget' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/wget'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/which' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/which'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/who' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/who'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/whoami' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/whoami'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/whois' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/whois'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/xargs' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/xargs'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/xz' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/xz'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/xzcat' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/xzcat'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/yes' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/yes'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/zcat' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/zcat'
'/nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/zcip' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/zcip'
'/nix/store/40fp58js07cyha2s6c5cql2gx55wjfag-util-linux-2.26/sbin/blkid' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/blkid'
'/nix/store/rgdlfxj2sxdb2qalakgjdmrp4ps8f4bc-lvm2-2.02.118/sbin/dmsetup' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/dmsetup'
'/nix/store/rgdlfxj2sxdb2qalakgjdmrp4ps8f4bc-lvm2-2.02.118/sbin/lvm' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/lvm'
'/nix/store/kbb18jwmnsj4fzdvm9ycksd5rqb2p3n9-mdadm-3.3/sbin/mdadm' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/mdadm'
'/nix/store/d0468c86p8akn438g1dcrg8lc93pk9sd-systemd-217/lib/systemd/systemd-udevd' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/systemd-udevd'
'/nix/store/d0468c86p8akn438g1dcrg8lc93pk9sd-systemd-217/bin/udevadm' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/udevadm'
'/nix/store/d0468c86p8akn438g1dcrg8lc93pk9sd-systemd-217/lib/udev/ata_id' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ata_id'
'/nix/store/d0468c86p8akn438g1dcrg8lc93pk9sd-systemd-217/lib/udev/cdrom_id' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/cdrom_id'
'/nix/store/d0468c86p8akn438g1dcrg8lc93pk9sd-systemd-217/lib/udev/scsi_id' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/scsi_id'
'/nix/store/d0468c86p8akn438g1dcrg8lc93pk9sd-systemd-217/lib/udev/v4l_id' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/v4l_id'
'/nix/store/cmxk3h2hb1msdpl7y5pgqhvcizfx839d-kmod-18/bin/kmod' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/kmod'
'/nix/store/8c6d849g0i0hdzcprwjc9nkc5q77yfnb-e2fsprogs-1.42.12/sbin/e2fsck' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/e2fsck'
'/nix/store/8c6d849g0i0hdzcprwjc9nkc5q77yfnb-e2fsprogs-1.42.12/sbin/tune2fs' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/tune2fs'
'/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/fsck.ext2' -> 'e2fsck'
'/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/fsck.ext3' -> 'e2fsck'
'/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/fsck.ext4' -> 'e2fsck'
'/nix/store/6k9z1sfl7kghmagwd205k3i81pbcw57s-glibc-2.21/lib/ld-linux-x86-64.so.2' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/lib/ld-linux-x86-64.so.2'
Copying libs for bin /nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/busybox
'/nix/store/6k9z1sfl7kghmagwd205k3i81pbcw57s-glibc-2.21/lib/libm.so.6' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/lib/libm.so.6'
'/nix/store/6k9z1sfl7kghmagwd205k3i81pbcw57s-glibc-2.21/lib/libm-2.21.so' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/lib/libm-2.21.so'
'/nix/store/6k9z1sfl7kghmagwd205k3i81pbcw57s-glibc-2.21/lib/libc.so.6' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/lib/libc.so.6'
'/nix/store/6k9z1sfl7kghmagwd205k3i81pbcw57s-glibc-2.21/lib/libc-2.21.so' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/lib/libc-2.21.so'
Copying libs for bin /nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/cdrom_id
'/nix/store/6k9z1sfl7kghmagwd205k3i81pbcw57s-glibc-2.21/lib/libpthread.so.0' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/lib/libpthread.so.0'
'/nix/store/6k9z1sfl7kghmagwd205k3i81pbcw57s-glibc-2.21/lib/libpthread-2.21.so' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/lib/libpthread-2.21.so'
Copying libs for bin /nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/mdadm
Copying libs for bin /nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/lvm
'/nix/store/d0468c86p8akn438g1dcrg8lc93pk9sd-systemd-217/lib/libudev.so.1' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/lib/libudev.so.1'
'/nix/store/d0468c86p8akn438g1dcrg8lc93pk9sd-systemd-217/lib/libudev.so.1.6.1' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/lib/libudev.so.1.6.1'
'/nix/store/6k9z1sfl7kghmagwd205k3i81pbcw57s-glibc-2.21/lib/libdl.so.2' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/lib/libdl.so.2'
'/nix/store/6k9z1sfl7kghmagwd205k3i81pbcw57s-glibc-2.21/lib/libdl-2.21.so' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/lib/libdl-2.21.so'
'/nix/store/rgdlfxj2sxdb2qalakgjdmrp4ps8f4bc-lvm2-2.02.118/lib/libdevmapper.so.1.02' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/lib/libdevmapper.so.1.02'
'/nix/store/6k9z1sfl7kghmagwd205k3i81pbcw57s-glibc-2.21/lib/librt.so.1' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/lib/librt.so.1'
'/nix/store/6k9z1sfl7kghmagwd205k3i81pbcw57s-glibc-2.21/lib/librt-2.21.so' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/lib/librt-2.21.so'
Copying libs for bin /nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/systemd-udevd
'/nix/store/40fp58js07cyha2s6c5cql2gx55wjfag-util-linux-2.26/lib/libblkid.so.1' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/lib/libblkid.so.1'
'/nix/store/40fp58js07cyha2s6c5cql2gx55wjfag-util-linux-2.26/lib/libblkid.so.1.1.0' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/lib/libblkid.so.1.1.0'
'/nix/store/cmxk3h2hb1msdpl7y5pgqhvcizfx839d-kmod-18/lib/libkmod.so.2' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/lib/libkmod.so.2'
'/nix/store/cmxk3h2hb1msdpl7y5pgqhvcizfx839d-kmod-18/lib/libkmod.so.2.2.8' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/lib/libkmod.so.2.2.8'
'/nix/store/hvgdnjmjwgjsxy64k1cjzcwk96s0clyd-acl-2.2.52/lib/libacl.so.1' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/lib/libacl.so.1'
'/nix/store/hvgdnjmjwgjsxy64k1cjzcwk96s0clyd-acl-2.2.52/lib/libacl.so.1.1.0' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/lib/libacl.so.1.1.0'
'/nix/store/40fp58js07cyha2s6c5cql2gx55wjfag-util-linux-2.26/lib/libuuid.so.1' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/lib/libuuid.so.1'
'/nix/store/40fp58js07cyha2s6c5cql2gx55wjfag-util-linux-2.26/lib/libuuid.so.1.3.0' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/lib/libuuid.so.1.3.0'
'/nix/store/cbbdgc2qccqb9wr0pr3q1zq0pxkvrrjm-attr-2.4.47/lib/libattr.so.1' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/lib/libattr.so.1'
'/nix/store/cbbdgc2qccqb9wr0pr3q1zq0pxkvrrjm-attr-2.4.47/lib/libattr.so.1.1.0' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/lib/libattr.so.1.1.0'
Copying libs for bin /nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/dmsetup
Copying libs for bin /nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/e2fsck
'/nix/store/8c6d849g0i0hdzcprwjc9nkc5q77yfnb-e2fsprogs-1.42.12/lib/libext2fs.so.2' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/lib/libext2fs.so.2'
'/nix/store/8c6d849g0i0hdzcprwjc9nkc5q77yfnb-e2fsprogs-1.42.12/lib/libext2fs.so.2.4' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/lib/libext2fs.so.2.4'
'/nix/store/8c6d849g0i0hdzcprwjc9nkc5q77yfnb-e2fsprogs-1.42.12/lib/libcom_err.so.2' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/lib/libcom_err.so.2'
'/nix/store/8c6d849g0i0hdzcprwjc9nkc5q77yfnb-e2fsprogs-1.42.12/lib/libcom_err.so.2.1' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/lib/libcom_err.so.2.1'
'/nix/store/8c6d849g0i0hdzcprwjc9nkc5q77yfnb-e2fsprogs-1.42.12/lib/libe2p.so.2' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/lib/libe2p.so.2'
'/nix/store/8c6d849g0i0hdzcprwjc9nkc5q77yfnb-e2fsprogs-1.42.12/lib/libe2p.so.2.3' -> '/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/lib/libe2p.so.2.3'
Copying libs for bin /nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/tune2fs
Copying libs for bin /nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/kmod
Copying libs for bin /nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/v4l_id
Copying libs for bin /nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ata_id
Copying libs for bin /nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/blkid
Copying libs for bin /nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/udevadm
Copying libs for bin /nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/scsi_id
stripping (with flags -s) in /nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/lib  /nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin 
strip:/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/mdadm: File format not recognized
patching /nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ata_id...
warning: working around a Linux kernel bug by creating a hole of 4096 bytes in ‘/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/ata_id’
patching /nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/blkid...
patching /nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/busybox...
patching /nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/cdrom_id...
warning: working around a Linux kernel bug by creating a hole of 4096 bytes in ‘/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/cdrom_id’
patching /nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/dmsetup...
warning: working around a Linux kernel bug by creating a hole of 2101248 bytes in ‘/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/dmsetup’
patching /nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/e2fsck...
patching /nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/kmod...
patching /nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/lvm...
warning: working around a Linux kernel bug by creating a hole of 2215936 bytes in ‘/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/lvm’
patching /nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/mdadm...
not an ELF executable
patching /nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/scsi_id...
warning: working around a Linux kernel bug by creating a hole of 4096 bytes in ‘/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/scsi_id’
patching /nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/systemd-udevd...
warning: working around a Linux kernel bug by creating a hole of 4096 bytes in ‘/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/systemd-udevd’
patching /nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/tune2fs...
patching /nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/udevadm...
warning: working around a Linux kernel bug by creating a hole of 4096 bytes in ‘/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/udevadm’
patching /nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/v4l_id...
warning: working around a Linux kernel bug by creating a hole of 4096 bytes in ‘/nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/v4l_id’
testing patched programs...
hello world
217
/nix/store/jg990hzan73yksf8gghmri5iszdrr8mg-stdenv/setup: line 888: /nix/store/37qidnf94fjc1v1mk052vqp3nkwbnryk-extra-utils/bin/mdadm: cannot execute binary file: Exec format error
builder for ‘/nix/store/g9qzybkprjcx76mwhpjsj6w6b1966p1h-extra-utils.drv’ failed with exit code 126
building path(s) ‘/nix/store/mxmmwh3mfgbdf5msd1s3wdbv90cjwwci-hyphen-2.8.8.tar.gz’
cannot build derivation ‘/nix/store/a7w09dd7323d7pkxg3sqyj0jwxddrbz8-stage-1-init.sh.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/7zl7sqkmfrdxsrinc9vnsy7v1i59f5df-initrd.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/94aqfnl3ycijmf1pcviw8lp1c55pfdbp-nixos-15.05pre60707.4e51a46.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/94aqfnl3ycijmf1pcviw8lp1c55pfdbp-nixos-15.05pre60707.4e51a46.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7339
