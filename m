From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] udisks slimming
Date: Fri, 22 Jun 2018 00:21:48 +0000
Message-ID: <42324.c399282861@nixpkgs.nixlore.dev>
In-Reply-To: <42324@nixpkgs.nixlore.dev>
References: <42324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42324#issuecomment-399282861
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changing `utillinux` to `utillinuxMinimal` in several package got it down to 158M and removing the previously unsupported filesystems reduced it down to

126M
```
4.0K    /nix/store/a4i0191lwa8ivpvkl7n5wmxqycaaracd-sendmail-script
32K /nix/store/n00zqffgf7fsf55cpyp5n09nkxs2r163-libcap-2.25-lib
44K /nix/store/297vamcm3s6y1v0n3maw3azqqkl38zxy-libaio-0.3.110
56K /nix/store/x3jhvyr7i3kknwars33sp1pi253pgnb7-libffi-3.2.1
80K /nix/store/fic0m2k8vzrgdrxnl6sqkcb80s3dyqvk-libgudev-232
84K /nix/store/4zbsj0ppsqjcrsh5ynl5yacphq2g7sjp-libbytesize-1.3
88K /nix/store/vazczz8xcz5yqd8d1h6bbibx57jhz899-json-c-0.13.1
112K    /nix/store/572pixkmvg0yl40qbxlzydxf32b3c54l-libndctl-60.3-man
144K    /nix/store/gf00m2nz8079di7ihc6fj75v5jbh8p8v-zlib-1.2.11
168K    /nix/store/kflzfl3lf66aznlwf3rr81gjginsz8lz-libatasmart-0.19
176K    /nix/store/v532hwqk0v0icghy0fdd8bs9acvkixcf-attr-2.4.47
200K    /nix/store/ni2gh1izlcz6isadbprkvclzcjgdlai5-acl-2.2.52
276K    /nix/store/3rjpda93017dcy7x1zywrkvmnw7ynipp-expat-2.2.5
344K    /nix/store/q203dqksgpxbqwsjifflny491vj3147q-nspr-4.19
396K    /nix/store/516ry6m1a0r0cpv94qz95ifz32f89vy9-readline-6.3p08
404K    /nix/store/50vyr0jvrmncyfb7g7h94bz23v708iz5-xz-5.2.4
412K    /nix/store/9c6bviwl3mi6qbqcgwjz2jk8x7nzazww-kmod-25
432K    /nix/store/kcrmgp9ac0gnm9ky9kip5qy94jirmh66-libndctl-60.3
460K    /nix/store/skf9arpqxmjm0n7nqkp39zkba0rgy9jb-lz4-131
504K    /nix/store/0w631513j8q4k4s69iwbszz0gg0rmasb-pcre-8.41
520K    /nix/store/ygaz55zcn49lz10y6m7yhwd7ngyz6hc7-popt-1.16
544K    /nix/store/bxbc9j43h4cmd3qpgaqbyrn39z8bzy9f-mpfr-4.0.1
564K    /nix/store/3pmjyfwxj33xhfv3mryz3ls8inpvgyyx-polkit-0.113
688K    /nix/store/14nlrnm6bv7z25c9ismlhc2mrxsriyq2-gmp-6.1.2
796K    /nix/store/29rsnwnx8648v3b7lr6nb7ic3kkn655g-libblockdev-2.18
848K    /nix/store/v9xh9l8wp89wpbjcbviw8cayyy6fh955-libgpg-error-1.28
992K    /nix/store/n5gjyzk0v6n3whwp8fhkfkcbvx47nl2l-gnused-4.5
1.1M    /nix/store/rxxf7mm56v26x362s72z4mkz05dz6zv3-mdadm-4.0
1.1M    /nix/store/xc1vs8m4n0rai5y55hhawi1nr2vvcqsn-cracklib-2.9.6
1.2M    /nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19
1.3M    /nix/store/0ck4h8vs058wlmkafq2yb8y72i2jar2w-libgcrypt-1.8.2
1.4M    /nix/store/k67hqvfg70m4hmw4cp6jvbqz0jmyb415-cryptsetup-1.7.5
1.4M    /nix/store/nvr0nm0af4hjwc24xpbf3rcnv59lf3ib-thin-provisioning-tools-0.7.6
1.6M    /nix/store/cdf9bjvgiybfyq4bjknxcmymis2c8zk9-util-linux-2.32
1.8M    /nix/store/m1042703dbxphbik2qpl4mksgqd1xslb-systemd-238-lib
2.3M    /nix/store/90k9gwsq4ix50rybds8r7lpssh56ci5j-parted-3.2
2.6M    /nix/store/rvfaa3fxhnbafn2mvxx5msqaip3afwx5-glibc-2.27-bin
3.0M    /nix/store/bx17bcz9z9gh7bjh22vi3qk3s8206izw-linux-pam-1.3.0
3.5M    /nix/store/59zqkm5wh967wjrj1nlyb3fzzgk1hili-db-4.8.30
3.6M    /nix/store/bq806l1ivgivgb5mpfzdan9x0yyqnvm7-udisks-2.7.6
3.6M    /nix/store/vjp3dbvj01w1m6xbfy9chiy3qnj54rgf-openssl-1.0.2o
4.3M    /nix/store/r5izd4v4j694l84yxixn20x90ianglsv-shadow-4.5
4.4M    /nix/store/22wcf2g9kwm7pm3f05qk5hbkv8hf5jrz-spidermonkey-17.0.0-lib
4.7M    /nix/store/x2aj629b5pqkzi7hkvx9j9ghjc7fp4c3-util-linux-2.32-bin
5.5M    /nix/store/6r6hk0qq5jd8n0sbfmpri0wd7icszi16-gcc-7.3.0-lib
7.0M    /nix/store/4iljxzj5cw5k83pihap6xfgma5y2iaab-lvm2-2.02.177
7.4M    /nix/store/hlrap9kqjnsg278cbmk1v48p65zck231-eudev-3.2.5
7.8M    /nix/store/fr9a6l744pzn2nc68ayksl1v4400r27w-ncurses-6.1
8.5M    /nix/store/h9cv9q2ylpa0jfdr81dvyid41zj1n88v-util-linux-2.32
13M /nix/store/2sym41rwn06nxhsnzv2yhca356za7vnj-glib-2.56.0
27M /nix/store/pr73kx0cdszbv9iw49g8dzi0nqxfjbx2-glibc-2.27
126M    total
```
I do not think I can get it down anymore.

@edolstra Using udev instead of eudev adds 47M the closure size but I guess it will already be in the closure, so it might not be that bad.

173M
```
4.0K    /nix/store/a4i0191lwa8ivpvkl7n5wmxqycaaracd-sendmail-script
16K /nix/store/frs59fdgiadnjhrbada0clc8xxnp1a4c-dns-root-data-2017-10-24
32K /nix/store/n00zqffgf7fsf55cpyp5n09nkxs2r163-libcap-2.25-lib
44K /nix/store/297vamcm3s6y1v0n3maw3azqqkl38zxy-libaio-0.3.110
56K /nix/store/x3jhvyr7i3kknwars33sp1pi253pgnb7-libffi-3.2.1
64K /nix/store/fzm6g41cpwlnraaavf4nz8wpsypyv0fl-libmnl-1.0.4
80K /nix/store/7vlw1w44q97v48siv18w74i5bsz47a25-bzip2-1.0.6.0.1-bin
80K /nix/store/ahhvj5zshffniczzflmdgbmdjhcfbpqr-libnfnetlink-1.0.1
80K /nix/store/fic0m2k8vzrgdrxnl6sqkcb80s3dyqvk-libgudev-232
84K /nix/store/4zbsj0ppsqjcrsh5ynl5yacphq2g7sjp-libbytesize-1.3
84K /nix/store/xr9wvcad9g9bfjr7x15n2nrzypghvkm4-bzip2-1.0.6.0.1
88K /nix/store/vazczz8xcz5yqd8d1h6bbibx57jhz899-json-c-0.13.1
96K /nix/store/x9qlswhrq9024x8xwnz6pfi93ps74chj-libtasn1-4.13
112K    /nix/store/572pixkmvg0yl40qbxlzydxf32b3c54l-libndctl-60.3-man
144K    /nix/store/gf00m2nz8079di7ihc6fj75v5jbh8p8v-zlib-1.2.11
148K    /nix/store/w9vd8rapflww34cq53yqdd9xawq78801-libmicrohttpd-0.9.59
168K    /nix/store/kflzfl3lf66aznlwf3rr81gjginsz8lz-libatasmart-0.19
176K    /nix/store/v532hwqk0v0icghy0fdd8bs9acvkixcf-attr-2.4.47
180K    /nix/store/ix32wkg4z56j44q5rdi5hai0r4biap02-gzip-1.9
200K    /nix/store/ni2gh1izlcz6isadbprkvclzcjgdlai5-acl-2.2.52
256K    /nix/store/qik84j8crx4i40579bnscbf70wbpmj9q-libnetfilter_conntrack-1.0.7
272K    /nix/store/s6l4vvcg55vcabvghifcdns2k8df7gpw-kexec-tools-2.0.17
276K    /nix/store/3rjpda93017dcy7x1zywrkvmnw7ynipp-expat-2.2.5
284K    /nix/store/1cvisr499m9ws1nqwak62g8lx1d6hyh4-libseccomp-2.3.3-lib
312K    /nix/store/bnkdm94h7hkr6lsqa0lx2i3vk5pak28x-libnftnl-1.1.0
344K    /nix/store/q203dqksgpxbqwsjifflny491vj3147q-nspr-4.19
352K    /nix/store/brngcibfhjq2bl2ynr7rn12h823kmx01-audit-2.8.3
396K    /nix/store/516ry6m1a0r0cpv94qz95ifz32f89vy9-readline-6.3p08
404K    /nix/store/50vyr0jvrmncyfb7g7h94bz23v708iz5-xz-5.2.4
412K    /nix/store/9c6bviwl3mi6qbqcgwjz2jk8x7nzazww-kmod-25
432K    /nix/store/clyfycwifd9ph9lynz7q2rnwpbxc0vjl-libidn2-2.0.5
432K    /nix/store/kcrmgp9ac0gnm9ky9kip5qy94jirmh66-libndctl-60.3
460K    /nix/store/skf9arpqxmjm0n7nqkp39zkba0rgy9jb-lz4-131
492K    /nix/store/8ncacs3sxakhgb0jcl5zwy745zaambl1-libapparmor-2.12.0
504K    /nix/store/0w631513j8q4k4s69iwbszz0gg0rmasb-pcre-8.41
504K    /nix/store/pjckpxnms2w3w83wklvzp9hji5sads4f-nettle-3.4
520K    /nix/store/ygaz55zcn49lz10y6m7yhwd7ngyz6hc7-popt-1.16
544K    /nix/store/bxbc9j43h4cmd3qpgaqbyrn39z8bzy9f-mpfr-4.0.1
564K    /nix/store/3pmjyfwxj33xhfv3mryz3ls8inpvgyyx-polkit-0.113
688K    /nix/store/14nlrnm6bv7z25c9ismlhc2mrxsriyq2-gmp-6.1.2
796K    /nix/store/3vqc8273i4x9iq145m0sl362h453k6h8-libblockdev-2.18
848K    /nix/store/v9xh9l8wp89wpbjcbviw8cayyy6fh955-libgpg-error-1.28
852K    /nix/store/dnmqswrs35b85pb6vzi6b6zngmwaz448-unbound-1.7.1-lib
868K    /nix/store/kb6qrv153plwi2qjrcmfykjxhwrw3pyy-libevent-2.1.8
992K    /nix/store/n5gjyzk0v6n3whwp8fhkfkcbvx47nl2l-gnused-4.5
1.1M    /nix/store/rxxf7mm56v26x362s72z4mkz05dz6zv3-mdadm-4.0
1.1M    /nix/store/xc1vs8m4n0rai5y55hhawi1nr2vvcqsn-cracklib-2.9.6
1.2M    /nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19
1.3M    /nix/store/0ck4h8vs058wlmkafq2yb8y72i2jar2w-libgcrypt-1.8.2
1.4M    /nix/store/dgv8a5yxim85rp1rc1wa0hxfg2s9mnps-pcre2-10.23
1.4M    /nix/store/nvr0nm0af4hjwc24xpbf3rcnv59lf3ib-thin-provisioning-tools-0.7.6
1.4M    /nix/store/vclgkmhb4a8xi25z6vxf1sainlg0sciv-cryptsetup-1.7.5
1.6M    /nix/store/59hdzi939fjw32yzblfz8jicyz3cnr9n-libunistring-0.9.9
1.6M    /nix/store/cdf9bjvgiybfyq4bjknxcmymis2c8zk9-util-linux-2.32
1.8M    /nix/store/m1042703dbxphbik2qpl4mksgqd1xslb-systemd-238-lib
2.3M    /nix/store/90k9gwsq4ix50rybds8r7lpssh56ci5j-parted-3.2
2.4M    /nix/store/c0fify8ir2wplmx3qb6qja8nbfwdvyhb-gnutls-3.6.2
2.6M    /nix/store/rvfaa3fxhnbafn2mvxx5msqaip3afwx5-glibc-2.27-bin
2.7M    /nix/store/b9rcg5p9is9dp2pk272rrlzd8rvs9z9v-iptables-1.6.2
3.0M    /nix/store/bx17bcz9z9gh7bjh22vi3qk3s8206izw-linux-pam-1.3.0
3.5M    /nix/store/59zqkm5wh967wjrj1nlyb3fzzgk1hili-db-4.8.30
3.6M    /nix/store/7x8l4hz6cmgava7c0ngdiqyfzb6jpj5g-udisks-2.7.6
3.6M    /nix/store/vjp3dbvj01w1m6xbfy9chiy3qnj54rgf-openssl-1.0.2o
3.6M    /nix/store/xqzqv15k0cv88jsi9n10v1xd2fnx6p2s-p11-kit-0.23.12
4.1M    /nix/store/kdsygh93bm3ji17azd79nfavcbwfw3k3-kbd-2.0.4
4.3M    /nix/store/r5izd4v4j694l84yxixn20x90ianglsv-shadow-4.5
4.4M    /nix/store/22wcf2g9kwm7pm3f05qk5hbkv8hf5jrz-spidermonkey-17.0.0-lib
4.7M    /nix/store/x2aj629b5pqkzi7hkvx9j9ghjc7fp4c3-util-linux-2.32-bin
5.5M    /nix/store/6r6hk0qq5jd8n0sbfmpri0wd7icszi16-gcc-7.3.0-lib
7.0M    /nix/store/k61hikmpns09p8csddc1q2g7sbplwba5-lvm2-2.02.177
7.8M    /nix/store/fr9a6l744pzn2nc68ayksl1v4400r27w-ncurses-6.1
8.5M    /nix/store/h9cv9q2ylpa0jfdr81dvyid41zj1n88v-util-linux-2.32
12M /nix/store/x6drb9dk0wj88lspd9jm8vdcihb2bnax-coreutils-8.29
13M /nix/store/2sym41rwn06nxhsnzv2yhca356za7vnj-glib-2.56.0
22M /nix/store/5pi082mkn91pmwrbhfn7hwg52vcppj5s-systemd-238
27M /nix/store/pr73kx0cdszbv9iw49g8dzi0nqxfjbx2-glibc-2.27
173M    total
```
