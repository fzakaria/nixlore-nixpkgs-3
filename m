From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptsetup: make systemd token modules discoverable
Date: Fri, 06 Feb 2026 02:20:43 +0000
Message-ID: <487497.c3857513543@nixpkgs.nixlore.dev>
In-Reply-To: <487497@nixpkgs.nixlore.dev>
References: <487497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487497#issuecomment-3857513543
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260206022043.XeFXZSbf0BqcNZFKgyIf-GouziIVOP7XvgjsUaMBb4I@z>

FYI:
```
$ patch -p1 < <(curl -L https://github.com/NixOS/nixpkgs/pull/487497.patch)
$ nix-build -A cryptsetup
$ nix-store --query --requisites `readlink result-bin` | sort > after
$ git reset --hard HEAD
$ nix-build -A cryptsetup
$ nix-store --query --requisites `readlink result-bin` | sort > before
$ diff -u before after
```
```diff
--- before      2026-02-05 18:19:48.639530837 -0800
+++ after       2026-02-05 18:19:13.995531460 -0800
@@ -1,17 +1,82 @@
+/nix/store/0kgwmi3n8ml2a041a5y9y9ycga3md4dq-pcre2-10.46
+/nix/store/0sqzgrx46b70cdcivn4n9axhmbiq1whi-libbpf-1.6.2
+/nix/store/1b05z3z1siix4zagbbjkx4dph5sfm9il-libevent-2.1.12
+/nix/store/1dqsnmn91dp58hvm788i93x90f8qjhs2-libapparmor-4.1.3
+/nix/store/2yipgwww06ygh45zinicba9ikw3fksxk-cryptsetup-2.8.3
+/nix/store/36q2camlpkqkwcxm1r8dfxz7whavs5az-libgcrypt-1.11.2-lib
+/nix/store/3ccwp233h2cxk472x9si9vavhbbdngmf-linux-pam-1.7.1
+/nix/store/40hw42yqxg3ppycayx9lqm24icl1z82z-util-linux-minimal-2.41.3-swap
+/nix/store/4h7ak3pg4y1bynhmdrxndx70ljxxgqyy-lz4-1.10.0-lib
+/nix/store/52k9wiwrj30z0ydk3czkjgj966m8afnv-kmod-31
+/nix/store/59k463mhfy0i74i6w7d9jabd2rzand2v-xz-5.8.2
+/nix/store/6bnijg8lrdqzdc8s143ss237ibh9x433-cryptsetup-2.8.3
+/nix/store/6gz4kzl3i8x44pssbnyiahvl5vyc9vcq-acl-2.3.2
+/nix/store/6jdchk7hlm0mzi9lgq69p0292y7n89vj-libssh2-1.11.1
+/nix/store/6z9rxl683q84w0igsfs8jdjam8zwyarp-gnupg-2.4.8
+/nix/store/79x341sy9nhg8g7901dcqdm3z32k4mra-libcap-ng-0.8.5
+/nix/store/81cfgyhfaadhh0vs4nf74yhcclgbav87-libxml2-2.15.1
 /nix/store/8fwg7nzmn4jvyw1r7y1653aiz1gz5d4z-util-linux-minimal-2.41.3-lib
+/nix/store/8ylzjm58ghiq60vklfy58j14sgryjjzw-curl-8.17.0
+/nix/store/9gdbdb3nwv46g92pzha8y5dmwk10fmhb-db-4.8.30
+/nix/store/a08waqaaz4yffn7ra1rdwrymn98v094a-libfido2-1.16.0
+/nix/store/b2wzx26vk2y2lcnwwqyv0yjhahxszxf7-libpwquality-1.4.5-lib
+/nix/store/bhz2i66mwm3vdyslixazss6a46h48ib5-bzip2-1.0.8
 /nix/store/bjzcn2mi0vi0wpn5hpn213vfqhyd3yng-libxcrypt-4.5.2
+/nix/store/bmv2llayynqvllh25qjpqp50hnav56iy-kbd-2.9.0
+/nix/store/bs6y5ycz8hx29pvdplgfhy67vfa403dr-getent-glibc-2.42-47
 /nix/store/c2mdl65f2jq8qngj4smb7f8y15zm3s7d-util-linux-minimal-2.41.3-login
+/nix/store/c5p8phmycgqjfrwzf0cpc740b6gvdac5-gmp-with-cxx-6.3.0
+/nix/store/cx3mp71jzyvqk1mfxghcsdycrhzfj8v1-audit-4.1.2-unstable-2025-09-06-lib
 /nix/store/d0d9wqmw5saaynfvmszsda3dmh5q82z8-libidn2-2.3.8
+/nix/store/dl74hiicwsr3b9ci8ssmqzr92vd4r2nm-libarchive-3.8.4-lib
 /nix/store/dlv50v62v4zm9ssjpl76q1s20rdv1wa9-libcap-2.77-lib
+/nix/store/f61qjpshnnf19zm9k7kakjwbrxzbswfn-libtasn1-4.21.0
+/nix/store/f8nvf7p00dw86sd3h2z7fp7xqhmrvf4p-libcap-2.77-lib
+/nix/store/fg597zq78kc4dpbh0is4khy1qfd81xw4-gmp-with-cxx-6.3.0
 /nix/store/g7lir5wb7g1a31szgw6n5wa0kbsq04zd-openssl-3.6.0
-/nix/store/hh9qjv7q59hgvkm1qxg2ggs824ccv74r-cryptsetup-2.8.3
+/nix/store/gmhmkl7vnkcwsm9pzykpi3wgwjrlgkwc-libpsl-0.21.5
+/nix/store/h4i7isda5kz7r8m2zjxy1lla5aw7m6bx-util-linux-minimal-2.41.3-mount
+/nix/store/hia37415k8ckpwnp8wqi54lw6xfxhvgl-krb5-1.22.1-lib
+/nix/store/hqjka260vqvnl1k73dwqqqhcx0yiy6c0-zstd-1.5.7
+/nix/store/hr16jj6ll2c5j9b81y47cm05zyb6pbqb-gnutls-3.8.11
+/nix/store/i2vmgx46q9hd3z6rigaiman3wl3i2gc4-coreutils-9.9
+/nix/store/igdw3jkpj7m445gfynips033jbf6179l-keyutils-1.6.3-lib
 /nix/store/j03k2ixa399jyadfkgcjvsl1sid6yli6-systemd-minimal-libs-258.3
 /nix/store/j2kgllgds4w7na8zqv1msi0mpvpjxda8-gcc-15.2.0-lib
 /nix/store/kbijm6lc9va8xann3cfyam0vczzmwkxj-xgcc-15.2.0-libgcc
+/nix/store/kif1ka2gbmazfdhvcj8n2wgmi87k99fl-p11-kit-0.25.10
 /nix/store/kn9jqbdnq8ngp0375r7nvlvn40gxlqfd-json-c-0.18
+/nix/store/l0bm29x6hcbj27940h2zh5f0xnxgx5k1-glibc-2.42-47-getent
 /nix/store/lpkviwdhal4xszrzqpm0g5qkgwa9ai3z-lvm2-2.03.38-lib
+/nix/store/nd1w5j1vdj2zmjpsj2iy075377whhzxk-kmod-31-lib
+/nix/store/nhpyszcx9i58dr93ny8020n4y31ni4lm-nettle-3.10.2
+/nix/store/pg31dfg86flb66k0qk0a5wf0wwhqznnb-libtpms-0.10.2
 /nix/store/pkphs076yz5ajnqczzj0588n6miph269-libunistring-1.4.1
-/nix/store/qkskhn7lzrmnhzjddp9idwc7kwz4699k-cryptsetup-2.8.3-bin
+/nix/store/pp25xaldx1banfr67b6crg0vzpqvg6p9-nghttp2-1.67.1-lib
+/nix/store/q5hdxy658850yynggmkjblbqfgs1w4nq-brotli-1.2.0-lib
+/nix/store/qxng7sn59mls3m6akfdx8s2rgpd1js74-dns-root-data-2025-04-14
+/nix/store/qyg62bc2xnpwz0fa9prqxvvk00zj4g9q-gnutar-1.35
+/nix/store/r2brpgcn6pwzra5pkc0fsc5sggfqqabf-cryptsetup-2.8.3-bin
+/nix/store/ri9paa3mri4kqakljak8ldvbcp7lpmif-zlib-1.3.1
+/nix/store/s2p0n1g69x4wrdzf96lw0dvy5i7aq6d3-unbound-1.24.2-lib
+/nix/store/s2v839549s7aaas4cmg2nza65xm30phc-libmicrohttpd-1.0.2
+/nix/store/s644cyhhkg9zjgk924ap5wwr96jn71d3-libffi-3.5.2
+/nix/store/v0s98dyb983l11kbsni6f821g6iy9r7x-cracklib-2.10.3
+/nix/store/vjr3vr7b6w0459h894kjspbhx74lmm6x-npth-1.8
+/nix/store/w4p8q8lyvy8469bl0g152c3blgm5f558-libseccomp-2.6.0-lib
 /nix/store/wb6rhpznjfczwlwx23zmdrrw74bayxw4-glibc-2.42-47
+/nix/store/wcg216wypmjpybvhr11vyj8zf5s12kmf-pcsclite-2.3.0-lib
+/nix/store/wf2yfa70lv7n5mg839h7i84ci73v9n37-elfutils-0.194
+/nix/store/wk3izl03hbljjcflxi9y1zji6i3wzn4n-tpm2-tss-4.1.3
+/nix/store/wqxnzm1jam669wfqnhjmgqc99xckh9nn-qrencode-4.1.1
+/nix/store/wzch4417m2inmr4xgh4y43acbbc2m41z-publicsuffix-list-0-unstable-2025-12-28
+/nix/store/x1avvg7xfcb6699afppcbd5qk24smg4n-nghttp3-1.13.1
+/nix/store/x9jqa2afhx1bwd8p32idimvpyvhcphiw-libgpg-error-1.55
+/nix/store/xxkq4krwgdzanqd9gihc4wkq7hv11ads-libassuan-3.0.2
+/nix/store/y6n0g6yj0hzdq31q1258jn372kflb4dg-attr-2.5.2
+/nix/store/ybbn5x16dv4fl3axxjkvvizsy0p9glgy-libcbor-0.13.0
 /nix/store/yjmjazfwljzajwq54xlr7vfz77spzr9y-gcc-15.2.0-libgcc
 /nix/store/yywbzjm7yy89y5z23jazngbv4585rqbr-popt-1.19
+/nix/store/zi565pibhgz582kxliylqpvmq1gq9z71-ngtcp2-1.18.0
+/nix/store/znwxah9wmvp1zn37psfr6lipdc6xb7kk-systemd-258.3
+/nix/store/zr1kd9y542s72plb00c8469xk6xaggia-kexec-tools-2.0.32
```
