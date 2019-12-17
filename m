From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nodePackages.dat :init at 13.13.1
Date: Tue, 17 Dec 2019 20:03:11 +0000
Message-ID: <75832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75832
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

###### Things done

Buld fails with the following error:
```
nix-env -f . -iA nodePackages.dat                                                                                                                                 ✔ 

installing 'node_dat-13.13.1'
these derivations will be built:
  /nix/store/00a94s7ma2swihp9f4ibm4g5zfs15c48-hypercore-crypto-1.0.0.tgz.drv
  /nix/store/0axh4g1pyaxsi91b0rk9kfvxmnx3alyn-nets-3.2.0.tgz.drv
  /nix/store/0iihcdg9125sc7is8qq0f8wkx4k3159m-k-rpc-4.3.1.tgz.drv
  /nix/store/0m0l52xaigi92z6kcranv31anyhzdwrj-corsify-2.1.0.tgz.drv
  /nix/store/0w1zkk75m2vgc2c4brh0qc3fpmky57h3-crypto-random-string-1.0.0.tgz.drv
  /nix/store/1099h5dz9r5kn9rg5vn3izsdnmp1pc7r-menu-string-1.3.0.tgz.drv
  /nix/store/15rawpc9545ih2brwjdz04fh692k7glf-lru-3.1.0.tgz.drv
  /nix/store/16q3dbg4p3c2p4yb8h58biwqxp1wdpbd-flat-tree-1.6.0.tgz.drv
  /nix/store/24z9kd1f2xva75qg34f7w7xw1vws95mp-recursive-watch-1.1.4.tgz.drv
  /nix/store/2bbj2kpgv755l7am9k9drpmi49dh0065-dns-discovery-6.2.3.tgz.drv
  /nix/store/2ljizsqc92s8brv02rwww6nv0pjlcy84-discovery-channel-5.5.1.tgz.drv
  /nix/store/2sslgpzp4lrh7gq9ik8wyqk6jlq891ng-connections-1.4.2.tgz.drv
  /nix/store/32wjqfjppjicazaivs4pi2s73zxr7k79-cliclopts-1.1.1.tgz.drv
  /nix/store/3mq2dkp57qapgqdaz24hb09xx7skydr9-sparse-bitfield-3.0.3.tgz.drv
  /nix/store/41pzrapy96q621w6m97lxq966dmxrjks-township-client-1.3.2.tgz.drv
  /nix/store/bz36ahs06kykdsd7qlsk78ah80zf8l6i-node-gyp-build-4.2.0.tgz.drv
  /nix/store/g369djr6r0h8374xgqha7hngfsribq3d-addintegrityfields.js.drv
  /nix/store/jvgpxzcdh0xgwd9mmiiwyjj638zdv1cx-pinpointDependencies.js.drv
  /nix/store/kwmx5hxcnpkv9y8i0md8bpa3sicq3694-addintegrityfields.js.drv
  /nix/store/4basbrdqc1p798662bml9ppz2wna3fca-node_node-gyp-build-4.2.0.drv
  /nix/store/4gpzjdmind18qxjf5g18s06i8hnhhp57-lodash.throttle-4.1.1.tgz.drv
  /nix/store/4mm3g9yh827l5pa9rlsmdw0mdk0z320c-atomic-batcher-1.0.2.tgz.drv
  /nix/store/4r8sm3adi26bzk880fqgb1v5v7k62lzc-dns-socket-3.0.0.tgz.drv
  /nix/store/509j3gqlhd4qlfphfkzs5yrkd1wj94rs-ap-0.1.0.tgz.drv
  /nix/store/526xp2g2m1arggp6qnmz94js6616nii3-update-notifier-2.5.0.tgz.drv
  /nix/store/56324mfz331s1sdcj1yhhqfh25xvp1xz-array-lru-1.1.1.tgz.drv
  /nix/store/62x1v8j0ajmb0mdsn2cil2vkp1qh298b-inspect-custom-symbol-1.1.1.tgz.drv
  /nix/store/65nqkjdg5r5lr3ivh8v60x2h0wim4h8b-unordered-set-1.1.0.tgz.drv
  /nix/store/66jpwhjac6yhznjj5qmc43fff6ijxqb0-varint-3.0.1.tgz.drv
  /nix/store/68dfg2gy6zjkbapjwr8bc2gjamzc9r8g-sodium-universal-2.0.0.tgz.drv
  /nix/store/6c0hpdbm7gr4bfp69vyqqd9af0zk5i36-fd-read-stream-1.1.0.tgz.drv
  /nix/store/6mrf9jvqpyrz6j8y8k4j8wqaam8kv21d-is-installed-globally-0.1.0.tgz.drv
  /nix/store/6rsapfhq72xvsxkgava8f87cy5v7swqm-parse-headers-2.0.3.tgz.drv
  /nix/store/70sflmh0k4xszr7nlb80cwg7rwrr40dz-k-bucket-3.3.1.tgz.drv
  /nix/store/75j6n44mf8bfcmpfz56x3w8na68lw1lz-ansi-split-1.0.1.tgz.drv
  /nix/store/7clnaipawsqlrawqxlk89a2w7z4d4q30-iterators-0.1.0.tgz.drv
  /nix/store/7k4na3yb74jrh0bklc47vrr9mxdxbfkr-count-trailing-zeros-1.0.1.tgz.drv
  /nix/store/7mni4fl3wyd9dxmfjvr3zvmdi9m1qnp6-bitfield-rle-2.2.1.tgz.drv
  /nix/store/7r91hgzqq1r6my2yr9mwbka6q09xdjmr-signed-varint-2.0.1.tgz.drv
  /nix/store/7vs25w9193vkyzbfykj4fcm5nd2c1g42-term-size-1.2.0.tgz.drv
  /nix/store/86118pwmkc2b8z2dmfwyxa5shplb2rni-speedometer-1.1.0.tgz.drv
  /nix/store/8frhn8zg9l8rbxl287ycj9ljp2cvhk5d-unordered-array-remove-1.0.2.tgz.drv
  /nix/store/8gkb058ddxvv1qgryhv8ymp58iffsrsc-protocol-buffers-encodings-1.1.0.tgz.drv
  /nix/store/8wyhazcbrffb05z18b9aili8rrxwffhv-content-types-0.1.0.tgz.drv
  /nix/store/91hjmgfw1zap2d7cp3y5k7p6b2m40wls-sodium-native-2.4.6.tgz.drv
  /nix/store/94j71qhy70ndpjjfv50880kgi487zvqy-hypercore-protocol-6.12.0.tgz.drv
  /nix/store/97jf7qri3n7hjqi4r5mqcnq386h0ff81-diffy-2.1.0.tgz.drv
  /nix/store/9aril8xj98641qsyyi5q7qwjvyzdzs1a-merkle-tree-stream-3.0.3.tgz.drv
  /nix/store/9bk8pjl2sc54hlf90dfigvpqz1ads5i8-random-access-memory-3.1.1.tgz.drv
  /nix/store/9rpwf0n4mz83gwbypbp185c472b9ph1h-unique-string-1.0.0.tgz.drv
  /nix/store/9y39bxq11hvdmzgwdm7985zc5mvx68ax-progress-string-1.2.2.tgz.drv
  /nix/store/a0dc4jc159zbvprq1nikwak62w9d0zya-dat-log-1.2.0.tgz.drv
  /nix/store/a0m0pslha20gr63hsdgahk7058ib0vcn-sodium-javascript-0.5.5.tgz.drv
  /nix/store/a62y6affhls0vfpd5h9hlr005dksfnzl-stream-collector-1.0.1.tgz.drv
  /nix/store/afi1mnms0z23zzw9hzj726zhl0l8grii-pretty-hash-1.0.1.tgz.drv
  /nix/store/ajsd65fqi6lylaprc9jndjylvgz2mic8-circular-append-file-1.0.1.tgz.drv
  /nix/store/ak6y26fs9zv87i08d6v26jbjvlvsz7lz-nanoassert-1.1.0.tgz.drv
  /nix/store/akwplng8y947sm59x56kdm5a1dz2hipy-neat-tasks-1.1.1.tgz.drv
  /nix/store/awkvig7pwp5ismhdb50ivivq4sajy32r-remove-array-items-1.1.1.tgz.drv
  /nix/store/ay9xcz2xfdrdv39pd96vfgdmfa6g8n7p-codecs-2.0.0.tgz.drv
  /nix/store/b3jfwh46spf183daa5bw0si6ig20bxxh-mirror-folder-3.0.0.tgz.drv
  /nix/store/b3mayk89bflg6hl9ndy3k34p9k377p82-boxen-1.3.0.tgz.drv
  /nix/store/b7zpyz83qa68p3awdva9nka8ycrhlm2g-dat-encoding-5.0.1.tgz.drv
  /nix/store/c63phagfss5vcfxh1w21g6yj7s3j4b76-ci-info-1.6.0.tgz.drv
  /nix/store/c98kv42nfpa5v7pvr5c3g585rks465qh-latest-version-3.1.0.tgz.drv
  /nix/store/cpxpqsnkjzdjs4gvhl5rdv0rlrqzmm91-nanoscheduler-1.0.3.tgz.drv
  /nix/store/cqb60bv1m12k0dlq7384h64vh3p1wp6p-cli-truncate-1.1.0.tgz.drv
  /nix/store/d0kgzmspwj091wsx96vrzc4mb82vd6hz-dat-json-1.0.3.tgz.drv
  /nix/store/dj4mr57khgzx3ap7imz23iy4cgk6s15b-last-one-wins-1.0.4.tgz.drv
  /nix/store/dzlwlnnzf4w41w6wkhm85ln2j9zab41z-is-ci-1.2.1.tgz.drv
  /nix/store/fg3yw0az231q67lhn53fmwn3qx8wfxww-timeout-refresh-1.0.1.tgz.drv
  /nix/store/fh9928ndb34qjdr3ynvv3s34nj0ir8x6-varint-5.0.0.tgz.drv
  /nix/store/fsl9mq4maix3chm6xcw9cm2l6bjdxnwc-global-dirs-0.1.1.tgz.drv
  /nix/store/g2h6n3cq6hka1wbf9pkd53wfxiaz2xhi-ansi-diff-1.1.1.tgz.drv
  /nix/store/g5z86gwdr486hv8n4zh85j4gzyiqynzx-napi-macros-1.8.2.tgz.drv
  /nix/store/g9083zli2q45lc133a56459l9djrpjp5-dat-dns-3.2.1.tgz.drv
  /nix/store/gl48x7wmnyw5f5csnfrrfv8gsn541bk8-is-string-1.0.4.tgz.drv
  /nix/store/gl8awgjsap79dvs8m8asd6v2qcbzbdzl-dat-link-resolve-2.3.0.tgz.drv
  /nix/store/gyha3ym0a8v1s7360lamzgllb6ylnwhr-nanotiming-7.3.1.tgz.drv
  /nix/store/h2kckdymvd84ky19yjir45q30as1fljk-append-tree-2.4.4.tgz.drv
  /nix/store/h32b68bxyd2li7cw976dj0yp4wvy77vw-hypercore-7.7.1.tgz.drv
  /nix/store/h8s65m2wfzrh1q7hfwjgkkd2vvzb54xk-xhr-2.5.0.tgz.drv
  /nix/store/haaf0vdmqx0miih28a1sn6ff7wqg0lbx-dat-node-3.5.15.tgz.drv
  /nix/store/hf084wbzhd2n4zpni3xj77i3m86pbxm5-memory-pager-1.5.0.tgz.drv
  /nix/store/i459qfgxgzv4annhchccw44r3ra05mik-dot-prop-4.2.0.tgz.drv
  /nix/store/ij8hdja6dx76569bghpmh9ac3h5jiid1-body-0.1.0.tgz.drv
  /nix/store/jjsw110s7kp7smn6s9d0bjmk9d9dwjpq-varint-4.0.1.tgz.drv
  /nix/store/jssp2ygkrw1fhvn6wq3b8awkpfwy6by0-napi-macros-2.0.0.tgz.drv
  /nix/store/k501lvvpr30indkz25aqcmicgcgqbzhx-k-bucket-4.0.1.tgz.drv
  /nix/store/khzdf9inmi7aviqskp8s44slws5ipzwi-fd-lock-1.0.2.tgz.drv
  /nix/store/kr5ri9b9clig69rqg0q8mwrlxjjnj7nz-throttle-1.0.3.tgz.drv
  /nix/store/kwicbqiiygac6mkiw5jphj2hkr8749x8-untildify-3.0.3.tgz.drv
  /nix/store/l866ml2sajgsqhn74nyw2an1l1qw44z8-blake2b-2.1.3.tgz.drv
  /nix/store/m47n32lb5075gs1pcc2mz51lgqgi4izs-mutexify-1.2.0.tgz.drv
  /nix/store/m65y664cxjap6r4zpbnqwdpkzarqi0yn-widest-line-2.0.1.tgz.drv
  /nix/store/m897drabcrkvf0dhm4bzh89w2jg7jwp4-ttl-1.3.1.tgz.drv
  /nix/store/mavypf02xw50vkgbl7l0gzxrr08bczpg-nanoguard-1.2.2.tgz.drv
  /nix/store/mwrc4js1qmz86hpyvhsdmgg7z5gv5qna-uint64be-2.0.2.tgz.drv
  /nix/store/n7k705sqlgmg2cq9pz9zxis3fq0ih7nw-discovery-swarm-5.1.4.tgz.drv
  /nix/store/nd6vni2b75138z7f2bqsgf3xv0m5bm3n-abstract-random-access-1.1.2.tgz.drv
  /nix/store/nkxfzc01da38kb6mrs7qmpkywqrj7xir-configstore-3.1.2.tgz.drv
  /nix/store/p6by33fprwdy66cram5q7y0q1npxygbq-stream-parser-0.3.1.tgz.drv
  /nix/store/pbsls1nvszhkr9y0gmk2zcc1qkqxbpln-dat-storage-1.1.1.tgz.drv
  /nix/store/pifpb41rxxklbxyd6hw6yp14wnf6xwn0-hyperdrive-network-speed-2.1.0.tgz.drv
  /nix/store/px50sv4ngnaflbvhyk25fg6hfryy12pi-bulk-write-stream-1.1.4.tgz.drv
  /nix/store/pz6yfqgbpapv1zv9zf10xdwym0gnn4yr-sorted-array-functions-1.2.0.tgz.drv
  /nix/store/q4cgiqxnvwkriz59pvvyiniaf06h3pyj-hyperdrive-9.16.0.tgz.drv
  /nix/store/qgxj7x46jgx9qdwah036z3479cjkdxlc-dat-secret-storage-4.0.1.tgz.drv
  /nix/store/qikxvik62f6m8ba4rz7gqm0byy8i3vbi-import-lazy-2.1.0.tgz.drv
  /nix/store/qrfr70f85lcn1nj85qrwwrp5ph21b8gw-dat-ignore-2.1.2.tgz.drv
  /nix/store/r39ffrqrq71b9grql42a8a3v4ks0q6gp-dns-packet-4.2.0.tgz.drv
  /nix/store/rfvrzk1w27z9vykjf5697zcf8fq524ir-blake2b-wasm-1.1.7.tgz.drv
  /nix/store/rgm6xwg4mc8w853g05ynlkvglri3vbyd-cli-boxes-1.0.0.tgz.drv
  /nix/store/rm7y36mnfw5s8wwdkim8iqw04007an29-toiletdb-1.4.1.tgz.drv
  /nix/store/rmqawhqvqkiywx9334m96kscvrv94s3p-fast-json-stable-stringify-2.1.0.tgz.drv
  /nix/store/rs8l35s8szpn598ka2fqx08cx0bfyip3-neat-log-2.4.0.tgz.drv
  /nix/store/rwlrsldzr7ysxccj8clv7l43ccxcdph5-subcommand-2.1.1.tgz.drv
  /nix/store/s5l1f3zhvys63rkv6pnlqzfnwsjyf9xk-codecs-1.2.1.tgz.drv
  /nix/store/s718k9l7vwrbnwhvik3dbh69hnwcw2s0-neat-input-1.10.0.tgz.drv
  /nix/store/s8gc0n99saa70wlkgmcl2gs9vjs38dhg-package-json-4.0.1.tgz.drv
  /nix/store/sb67881nnkkz20ldq8dj4ara3wra22ma-multi-random-access-2.1.1.tgz.drv
  /nix/store/sg0rnznqcbxvwyw7ji2xwk32ra2yw3l3-dat-registry-4.0.1.tgz.drv
  /nix/store/simp3x22i0gb3z3ydnkwmyc5kfijdnhg-http-methods-0.1.0.tgz.drv
  /nix/store/ss00qnlfxyc7qg2nd1x0x8glw609wrf2-fast-bitfield-1.2.2.tgz.drv
  /nix/store/sykahyzfyp9x8jy4rxdkk8caxqlfv02n-sorted-indexof-1.0.0.tgz.drv
  /nix/store/v10a1kwimmdh6j5kz0nvw05viaafhnr8-nanobus-4.4.0.tgz.drv
  /nix/store/v3z6vgr50bb730pjf1p63lyc197xmy8j-dat-doctor-2.1.2.tgz.drv
  /nix/store/vgiddk2h8h0hjzf05ss681syv4sk4n81-stream-shift-1.0.1.tgz.drv
  /nix/store/vjmrxy3mzkl2xz77gf2gg0cy6g0mw7gd-neat-log-3.1.0.tgz.drv
  /nix/store/w8qz7yaa6idcc87s0drq9phz6zcg35k2-hyperdrive-http-4.4.0.tgz.drv
  /nix/store/w9y1dlcws299kgisq39fan4ghaig166a-unixify-1.0.0.tgz.drv
  /nix/store/wnf0mshkmvlsirc41fbzvc50jah7nlmd-xsalsa20-1.1.0.tgz.drv
  /nix/store/wwpw2mrwjx8hma4wv7i51x2njr0akghf-utp-native-1.7.3.tgz.drv
  /nix/store/x884mjfm6lz05fzbmghl99yf3i9acwn5-neat-spinner-1.0.0.tgz.drv
  /nix/store/xckjrsq99djp7g6m1854aym2yz0gzy5r-siphash24-1.1.1.tgz.drv
  /nix/store/xhs3a0xl28kpb768pq45fa17j7bwd3qn-utp-native-2.1.5.tgz.drv
  /nix/store/xs8rv2hx0l6a91a4fi2x6d193s7gsspc-multicast-dns-7.2.0.tgz.drv
  /nix/store/xzksnak1xmkpr35xjzp4xd59f327i3lr-prettier-bytes-1.0.4.tgz.drv
  /nix/store/yd3n19drnq7rsby6ilfjigcv0y7cca57-length-prefixed-message-3.0.4.tgz.drv
  /nix/store/yhnds4bnyh1c561fjg8q0gi7v35zmpi2-dat-13.13.1.tgz.drv
  /nix/store/ymagyr5dg2z2cgrb4iw3k8dggqw9yafw-ansi-align-2.0.0.tgz.drv
  /nix/store/yrr4h80kz60ni3b5nc07jx153bwlfrzc-is-options-1.0.1.tgz.drv
  /nix/store/yzah8fpw62xcvim22zaf9c5pw962nays-dat-swarm-defaults-1.0.2.tgz.drv
  /nix/store/z3bpijb1prvwann577b1cdqb6hg4i4g6-bittorrent-dht-7.10.0.tgz.drv
  /nix/store/z3mbh0jgcvhv6xp6flv0lim20nkcyj8g-keypress-0.2.1.tgz.drv
  /nix/store/zgb0ww824czq72agiqc0inxxd51k6k94-directory-index-html-2.1.0.tgz.drv
  /nix/store/zrclqr7zbzi71wgrbyv47paqfjwcjwgm-node-gyp-build-3.9.0.tgz.drv
  /nix/store/zyr1k4m2arsvziavcfl7bm3n5rdk3lqi-write-file-atomic-2.4.3.tgz.drv
  /nix/store/zzid033ag4cqh8kkxb094s7bf7h34lik-unordered-set-2.0.1.tgz.drv
  /nix/store/cbw6487wqdc9jg44i51v0vkra70hjwvi-node_dat-13.13.1.drv
these paths will be fetched (26.54 MiB download, 244.34 MiB unpacked):
  /nix/store/0a85n9y8w7ivjj584vk82d4778452lig-to-buffer-1.1.1.tgz
  /nix/store/1pl2m0lmrwmmq50bvkzizlrrmay9i6fy-xdg-basedir-3.0.0.tgz
  /nix/store/1rrkm410vp3xw8v2j0j5b9nxmg233lw6-util-linux-2.33.2-dev
  /nix/store/23irz8l1axz7kll20dqb5zcdg48h32nx-thunky-1.1.0.tgz
  /nix/store/2n37yvlkcmvfcmvjj1bmjv0f4xlgg2yz-stack-trace-0.0.10.tgz
  /nix/store/2n5qkqdr75ifmap43rgvicivymk7n92w-winston-2.1.1.tgz
  /nix/store/2pc30dnwx91sjhhv947b4vmxi1hnvq8n-signal-exit-3.0.2.tgz
  /nix/store/2scfk50vq38cidvbv6j0kj86i0zxsx5k-string-width-2.1.1.tgz
  /nix/store/35w0c1f0rw19x6p1b4b9lvbc3x23w8cs-util-deprecate-1.0.2.tgz
  /nix/store/38s551sc6kx6j616fi1nnj228hq3i3b2-sshpk-1.16.1.tgz
  /nix/store/42b6lbplga1lbz8cn9d51j74w4g2y6b0-strip-eof-1.0.0.tgz
  /nix/store/49kqql1h5njvh7cmlsyrnrl6ljqnjy1q-rimraf-2.7.1.tgz
  /nix/store/528x99gc947pl56y4lgmm4a9d4m8mhm4-rusha-0.8.13.tgz
  /nix/store/619dk008mxwmnwjp1kdx9rv8cmlp3z7l-static-extend-0.1.2.tgz
  /nix/store/63hfa6y2p5fbrjasjilhgskv08p3sp1w-utile-0.3.0.tgz
  /nix/store/8cqj54pff0s2jhil3lxy3r0m1is0x800-which-1.3.1.tgz
  /nix/store/9bd9n0k5ww99m2irbyv9kfrzrcpgng83-source-map-resolve-0.5.2.tgz
  /nix/store/9f8j0b9b9zvna19w9c2cb51qqy7nln0m-snapdragon-util-3.0.1.tgz
  /nix/store/9q51lrizxa0llyy42iwsmgsrk90y8yis-to-object-path-0.3.0.tgz
  /nix/store/a3vihfaa2ryci8p5v5y7dwyqgqghdxfd-split-string-3.1.0.tgz
  /nix/store/aazscwmbmx7n91nx2rr118iq4a0a6h9v-safe-buffer-5.1.2.tgz
  /nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources
  /nix/store/ayxlyk7jf53masjr87bw8pymfz358qdr-run-series-1.1.8.tgz
  /nix/store/bcvwjwg1zbngvjv57nkppv5kkjh4xfvl-simple-get-3.1.0.tgz
  /nix/store/c4w4vf1afbah7dhfalc28i1diihp2s9w-shebang-regex-1.0.0.tgz
  /nix/store/clildawvd8ykm8ni5yqdizfp14nji8vd-tough-cookie-2.4.3.tgz
  /nix/store/cnapsycwv8wb9iqpaiyiypj02y2i8lnj-util-linux-2.33.2
  /nix/store/dpacg0ppk26x8vwr7f68naszk7sidhq8-source-map-0.5.7.tgz
  /nix/store/f201bdwdhwqnn6q94rcg1nh7ckkhd4ik-to-regex-range-2.1.1.tgz
  /nix/store/f5z033w9f95lhiy1vapa8a44mjgaj7d8-snapdragon-node-2.1.1.tgz
  /nix/store/g21ar084fqc710br78cdxj9d4l1vhmqf-source-map-url-0.4.0.tgz
  /nix/store/g86vjrib9ypnni2kl3lm1rpgxwr32i5n-url-parse-lax-1.0.0.tgz
  /nix/store/gll14kwxsz9ggfhngafafh64rv4a02fr-semver-5.7.1.tgz
  /nix/store/h5cknby55g5srfbnw5vabb52c7vsisc4-unzip-response-2.0.1.tgz
  /nix/store/hj7p7yvnn1663sl52lcahcr7nl1m8d7y-set-value-2.0.1.tgz
  /nix/store/hkdfsf6gmzslax6v0izh15aw9s6kw2zm-string_decoder-1.1.1.tgz
  /nix/store/hljswnl6z9ix9ly5x546d6qjia9wpp60-snapdragon-0.8.2.tgz
  /nix/store/i1lkgrv7l3s8hl58rswr9n2ag9zzm0lq-util-linux-2.33.2-bin
  /nix/store/ikpdr887y96sybx61gy4yag0lyrwky0q-yallist-2.1.2.tgz
  /nix/store/j93r3grj36pzbq4bz47qfximx7ffawgy-xtend-4.0.2.tgz
  /nix/store/jkmzw6xwl4pqadq5sb8r895vsb3k11q5-shebang-command-1.2.0.tgz
  /nix/store/k4my4lczsa9i0ay5a3252pqsb92g3cnx-semver-diff-2.1.0.tgz
  /nix/store/kbb461ljysngpa4v2w32wvbf2rzy46mg-strip-ansi-4.0.0.tgz
  /nix/store/kr0cwrqxjdjx9zr98mv7q0di7dqnxlby-to-regex-3.0.2.tgz
  /nix/store/l00dhyvywymcy3345znvkfm4lvw4z0q2-slice-ansi-1.0.0.tgz
  /nix/store/m597499nqdp0mdnj3mr83c99p2l6wm0l-safe-buffer-5.2.0.tgz
  /nix/store/mfaakxwjpl42472h7p9vvafm3nid6m99-revalidator-0.1.8.tgz
  /nix/store/mkji4gkga8az4bsyfals7clzx68h0zqq-uuid-3.3.3.tgz
  /nix/store/mzyhh82sa8l2w01wxzp3wnbdxyv8ql2i-tarWrapper
  /nix/store/p2a55pi17q2i9dnwlcbfc9mk0iwmw9dl-safer-buffer-2.1.2.tgz
  /nix/store/p3m1kn6hyinns1p9g95mz74q9hbjqk2k-strip-json-comments-2.0.1.tgz
  /nix/store/phsi152rnh2z4xxvyxcqsdswngmvcdnn-simple-concat-1.0.0.tgz
  /nix/store/pjma93pkqdyjybpgmmyhyz0glpx5sw8y-typedarray-0.0.6.tgz
  /nix/store/q49b2g88cml42b3zl7w3q099n9nq7dzv-urix-0.1.0.tgz
  /nix/store/q9drqpfb11zad973l2q5h08yc81l4skp-uri-js-4.2.2.tgz
  /nix/store/rqnp3mxxf03pnvnm7rd7vkz04gqmki3h-supports-color-5.5.0.tgz
  /nix/store/s1dyvar6kxm4gdkn6wm4lv8y5vha4yyq-tunnel-agent-0.6.0.tgz
  /nix/store/s3g883kwf6q8f9rm3c7dd0sqs0ldcbg6-tweetnacl-0.14.5.tgz
  /nix/store/shrjl7kvwg6hhxczbs45lzd4rhzakxy5-use-3.1.1.tgz
  /nix/store/srqc391azzqdpajsn5fvp2rg55agdllj-unset-value-1.0.0.tgz
  /nix/store/vl7c4dx9dbwmagjp332ybylls292kd44-ret-0.1.15.tgz
  /nix/store/w2cyj8h3fbaahjnsic4i5s4m1m3cx5bb-safe-regex-1.1.0.tgz
  /nix/store/wa4iwdsy5dsa4fpgkmfb3wbkln886im5-wrappy-1.0.2.tgz
  /nix/store/whpnlfj79vd8p175rp1bwg0x7wz5lmj1-stdenv-linux
  /nix/store/wm71kdas3zajakw8zkfzf51fbr6vas3g-thunky-0.1.0.tgz
  /nix/store/wpi89y86krq9rbvwcbx0hc36ibp5d0v7-stdenv-linux
  /nix/store/x7jm3cmy61528gb9m92cpmdwk3s8zag6-verror-1.10.0.tgz
  /nix/store/y8aq3s1449iwpqfzsmgw6d7frawb9rak-timed-out-4.0.1.tgz
  /nix/store/yaakqw1scjvj91vb14b29d4hvj8ldxfq-shadow-4.7
  /nix/store/yim9jaglwfmy53sadvr7gs11am46mfzn-union-value-1.0.1.tgz
  /nix/store/z2m4yadq46lg96hz9a44wg68whsyjikf-stream-each-1.2.3.tgz
  /nix/store/zsb1346ibkk5vfcvkajfc8yzrg5wcnsv-simple-sha1-2.1.2.tgz
copying path '/nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources' from 'https://cache.nixos.org'...
copying path '/nix/store/mfaakxwjpl42472h7p9vvafm3nid6m99-revalidator-0.1.8.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/vl7c4dx9dbwmagjp332ybylls292kd44-ret-0.1.15.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/49kqql1h5njvh7cmlsyrnrl6ljqnjy1q-rimraf-2.7.1.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/ayxlyk7jf53masjr87bw8pymfz358qdr-run-series-1.1.8.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/528x99gc947pl56y4lgmm4a9d4m8mhm4-rusha-0.8.13.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/aazscwmbmx7n91nx2rr118iq4a0a6h9v-safe-buffer-5.1.2.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/m597499nqdp0mdnj3mr83c99p2l6wm0l-safe-buffer-5.2.0.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/w2cyj8h3fbaahjnsic4i5s4m1m3cx5bb-safe-regex-1.1.0.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/p2a55pi17q2i9dnwlcbfc9mk0iwmw9dl-safer-buffer-2.1.2.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/gll14kwxsz9ggfhngafafh64rv4a02fr-semver-5.7.1.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/k4my4lczsa9i0ay5a3252pqsb92g3cnx-semver-diff-2.1.0.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/hj7p7yvnn1663sl52lcahcr7nl1m8d7y-set-value-2.0.1.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/yaakqw1scjvj91vb14b29d4hvj8ldxfq-shadow-4.7' from 'https://cache.nixos.org'...
copying path '/nix/store/c4w4vf1afbah7dhfalc28i1diihp2s9w-shebang-regex-1.0.0.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/jkmzw6xwl4pqadq5sb8r895vsb3k11q5-shebang-command-1.2.0.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/2pc30dnwx91sjhhv947b4vmxi1hnvq8n-signal-exit-3.0.2.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/phsi152rnh2z4xxvyxcqsdswngmvcdnn-simple-concat-1.0.0.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/bcvwjwg1zbngvjv57nkppv5kkjh4xfvl-simple-get-3.1.0.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/zsb1346ibkk5vfcvkajfc8yzrg5wcnsv-simple-sha1-2.1.2.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/l00dhyvywymcy3345znvkfm4lvw4z0q2-slice-ansi-1.0.0.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/hljswnl6z9ix9ly5x546d6qjia9wpp60-snapdragon-0.8.2.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/f5z033w9f95lhiy1vapa8a44mjgaj7d8-snapdragon-node-2.1.1.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/9f8j0b9b9zvna19w9c2cb51qqy7nln0m-snapdragon-util-3.0.1.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/dpacg0ppk26x8vwr7f68naszk7sidhq8-source-map-0.5.7.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/9bd9n0k5ww99m2irbyv9kfrzrcpgng83-source-map-resolve-0.5.2.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/g21ar084fqc710br78cdxj9d4l1vhmqf-source-map-url-0.4.0.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/a3vihfaa2ryci8p5v5y7dwyqgqghdxfd-split-string-3.1.0.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/38s551sc6kx6j616fi1nnj228hq3i3b2-sshpk-1.16.1.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/2n37yvlkcmvfcmvjj1bmjv0f4xlgg2yz-stack-trace-0.0.10.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/619dk008mxwmnwjp1kdx9rv8cmlp3z7l-static-extend-0.1.2.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/whpnlfj79vd8p175rp1bwg0x7wz5lmj1-stdenv-linux' from 'https://cache.nixos.org'...
copying path '/nix/store/wpi89y86krq9rbvwcbx0hc36ibp5d0v7-stdenv-linux' from 'https://cache.nixos.org'...
copying path '/nix/store/z2m4yadq46lg96hz9a44wg68whsyjikf-stream-each-1.2.3.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/hkdfsf6gmzslax6v0izh15aw9s6kw2zm-string_decoder-1.1.1.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/2scfk50vq38cidvbv6j0kj86i0zxsx5k-string-width-2.1.1.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/kbb461ljysngpa4v2w32wvbf2rzy46mg-strip-ansi-4.0.0.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/42b6lbplga1lbz8cn9d51j74w4g2y6b0-strip-eof-1.0.0.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/p3m1kn6hyinns1p9g95mz74q9hbjqk2k-strip-json-comments-2.0.1.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/rqnp3mxxf03pnvnm7rd7vkz04gqmki3h-supports-color-5.5.0.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/wm71kdas3zajakw8zkfzf51fbr6vas3g-thunky-0.1.0.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/mzyhh82sa8l2w01wxzp3wnbdxyv8ql2i-tarWrapper' from 'https://cache.nixos.org'...
copying path '/nix/store/23irz8l1axz7kll20dqb5zcdg48h32nx-thunky-1.1.0.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/y8aq3s1449iwpqfzsmgw6d7frawb9rak-timed-out-4.0.1.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/0a85n9y8w7ivjj584vk82d4778452lig-to-buffer-1.1.1.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/9q51lrizxa0llyy42iwsmgsrk90y8yis-to-object-path-0.3.0.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/kr0cwrqxjdjx9zr98mv7q0di7dqnxlby-to-regex-3.0.2.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/f201bdwdhwqnn6q94rcg1nh7ckkhd4ik-to-regex-range-2.1.1.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/clildawvd8ykm8ni5yqdizfp14nji8vd-tough-cookie-2.4.3.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/s1dyvar6kxm4gdkn6wm4lv8y5vha4yyq-tunnel-agent-0.6.0.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/s3g883kwf6q8f9rm3c7dd0sqs0ldcbg6-tweetnacl-0.14.5.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/pjma93pkqdyjybpgmmyhyz0glpx5sw8y-typedarray-0.0.6.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/yim9jaglwfmy53sadvr7gs11am46mfzn-union-value-1.0.1.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/srqc391azzqdpajsn5fvp2rg55agdllj-unset-value-1.0.0.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/h5cknby55g5srfbnw5vabb52c7vsisc4-unzip-response-2.0.1.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/q9drqpfb11zad973l2q5h08yc81l4skp-uri-js-4.2.2.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/q49b2g88cml42b3zl7w3q099n9nq7dzv-urix-0.1.0.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/g86vjrib9ypnni2kl3lm1rpgxwr32i5n-url-parse-lax-1.0.0.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/shrjl7kvwg6hhxczbs45lzd4rhzakxy5-use-3.1.1.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/35w0c1f0rw19x6p1b4b9lvbc3x23w8cs-util-deprecate-1.0.2.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/cnapsycwv8wb9iqpaiyiypj02y2i8lnj-util-linux-2.33.2' from 'https://cache.nixos.org'...
copying path '/nix/store/63hfa6y2p5fbrjasjilhgskv08p3sp1w-utile-0.3.0.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/mkji4gkga8az4bsyfals7clzx68h0zqq-uuid-3.3.3.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/x7jm3cmy61528gb9m92cpmdwk3s8zag6-verror-1.10.0.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/8cqj54pff0s2jhil3lxy3r0m1is0x800-which-1.3.1.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/2n5qkqdr75ifmap43rgvicivymk7n92w-winston-2.1.1.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/wa4iwdsy5dsa4fpgkmfb3wbkln886im5-wrappy-1.0.2.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/1pl2m0lmrwmmq50bvkzizlrrmay9i6fy-xdg-basedir-3.0.0.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/j93r3grj36pzbq4bz47qfximx7ffawgy-xtend-4.0.2.tgz' from 'https://cache.nixos.org'...
copying path '/nix/store/ikpdr887y96sybx61gy4yag0lyrwky0q-yallist-2.1.2.tgz' from 'https://cache.nixos.org'...
building '/nix/store/nd6vni2b75138z7f2bqsgf3xv0m5bm3n-abstract-random-access-1.1.2.tgz.drv'...
building '/nix/store/g369djr6r0h8374xgqha7hngfsribq3d-addintegrityfields.js.drv'...
copying path '/nix/store/i1lkgrv7l3s8hl58rswr9n2ag9zzm0lq-util-linux-2.33.2-bin' from 'https://cache.nixos.org'...
building '/nix/store/kwmx5hxcnpkv9y8i0md8bpa3sicq3694-addintegrityfields.js.drv'...
building '/nix/store/ymagyr5dg2z2cgrb4iw3k8dggqw9yafw-ansi-align-2.0.0.tgz.drv'...
error checking the existence of http://tarballs.nixos.org/sha1/9a8eac8ff79866f3f9b4bb1443ca778f1598aeda:
curl: (28) Resolving timed out after 15000 milliseconds

trying https://registry.npmjs.org/abstract-random-access/-/abstract-random-access-1.1.2.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
building '/nix/store/g2h6n3cq6hka1wbf9pkd53wfxiaz2xhi-ansi-diff-1.1.1.tgz.drv'...
error checking the existence of http://tarballs.nixos.org/sha1/c36aeccba563b89ceb556f3690f0b1d9e3547f7f:
curl: (28) Resolving timed out after 15000 milliseconds

trying https://registry.npmjs.org/ansi-align/-/ansi-align-2.0.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://registry.npmjs.org/ansi-diff/-/ansi-diff-1.1.1.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  3056  100  3056    0     0    287      0  0:00:10  0:00:10 --:--:--   687
copying path '/nix/store/1rrkm410vp3xw8v2j0j5b9nxmg233lw6-util-linux-2.33.2-dev' from 'https://cache.nixos.org'...
100  1875  100  1875    0     0    119      0  0:00:15  0:00:15 --:--:--   461
building '/nix/store/75j6n44mf8bfcmpfz56x3w8na68lw1lz-ansi-split-1.0.1.tgz.drv'...
building '/nix/store/509j3gqlhd4qlfphfkzs5yrkd1wj94rs-ap-0.1.0.tgz.drv'...

trying https://registry.npmjs.org/ap/-/ap-0.1.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://registry.npmjs.org/ansi-split/-/ansi-split-1.0.1.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1682  100  1682    0     0   7188      0 --:--:-- --:--:-- --:--:--  7188
100  2077  100  2077    0     0   8914      0 --:--:-- --:--:-- --:--:--  8914
building '/nix/store/h2kckdymvd84ky19yjir45q30as1fljk-append-tree-2.4.4.tgz.drv'...
100  3070  100  3070    0     0   1002      0  0:00:03  0:00:03 --:--:--  1002
building '/nix/store/56324mfz331s1sdcj1yhhqfh25xvp1xz-array-lru-1.1.1.tgz.drv'...

trying https://registry.npmjs.org/append-tree/-/append-tree-2.4.4.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
building '/nix/store/4mm3g9yh827l5pa9rlsmdw0mdk0z320c-atomic-batcher-1.0.2.tgz.drv'...
100 10195  100 10195    0     0  25941      0 --:--:-- --:--:-- --:--:-- 25941

trying https://registry.npmjs.org/array-lru/-/array-lru-1.1.1.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  4551  100  4551    0     0  26928      0 --:--:-- --:--:-- --:--:-- 26928
building '/nix/store/7mni4fl3wyd9dxmfjvr3zvmdi9m1qnp6-bitfield-rle-2.2.1.tgz.drv'...
building '/nix/store/z3bpijb1prvwann577b1cdqb6hg4i4g6-bittorrent-dht-7.10.0.tgz.drv'...

trying https://registry.npmjs.org/atomic-batcher/-/atomic-batcher-1.0.2.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  2632  100  2632    0     0  12073      0 --:--:-- --:--:-- --:--:-- 12073
building '/nix/store/l866ml2sajgsqhn74nyw2an1l1qw44z8-blake2b-2.1.3.tgz.drv'...

trying https://registry.npmjs.org/bitfield-rle/-/bitfield-rle-2.2.1.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  3627  100  3627    0     0  24673      0 --:--:-- --:--:-- --:--:-- 24673
building '/nix/store/rfvrzk1w27z9vykjf5697zcf8fq524ir-blake2b-wasm-1.1.7.tgz.drv'...

trying https://registry.npmjs.org/bittorrent-dht/-/bittorrent-dht-7.10.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 21631  100 21631    0     0   115k      0 --:--:-- --:--:-- --:--:--  114k

trying https://registry.npmjs.org/blake2b/-/blake2b-2.1.3.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 55759  100 55759    0     0   128k      0 --:--:-- --:--:-- --:--:--  128k
building '/nix/store/ij8hdja6dx76569bghpmh9ac3h5jiid1-body-0.1.0.tgz.drv'...
building '/nix/store/b3mayk89bflg6hl9ndy3k34p9k377p82-boxen-1.3.0.tgz.drv'...

trying https://registry.npmjs.org/blake2b-wasm/-/blake2b-wasm-1.1.7.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 13091  100 13091    0     0  35670      0 --:--:-- --:--:-- --:--:-- 35670

trying https://registry.npmjs.org/body/-/body-0.1.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  2507  100  2507    0     0  16174      0 --:--:-- --:--:-- --:--:-- 16174
building '/nix/store/px50sv4ngnaflbvhyk25fg6hfryy12pi-bulk-write-stream-1.1.4.tgz.drv'...
building '/nix/store/c63phagfss5vcfxh1w21g6yj7s3j4b76-ci-info-1.6.0.tgz.drv'...

trying https://registry.npmjs.org/boxen/-/boxen-1.3.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  3400  100  3400    0     0  27200      0 --:--:-- --:--:-- --:--:-- 27200
building '/nix/store/ajsd65fqi6lylaprc9jndjylvgz2mic8-circular-append-file-1.0.1.tgz.drv'...

trying https://registry.npmjs.org/bulk-write-stream/-/bulk-write-stream-1.1.4.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://registry.npmjs.org/ci-info/-/ci-info-1.6.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  2681  100  2681    0     0  20465      0 --:--:-- --:--:-- --:--:-- 20465
building '/nix/store/rgm6xwg4mc8w853g05ynlkvglri3vbyd-cli-boxes-1.0.0.tgz.drv'...
100  4573  100  4573    0     0  30284      0 --:--:-- --:--:-- --:--:-- 30284

trying https://registry.npmjs.org/circular-append-file/-/circular-append-file-1.0.1.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
building '/nix/store/cqb60bv1m12k0dlq7384h64vh3p1wp6p-cli-truncate-1.1.0.tgz.drv'...
100  1979  100  1979    0     0   2243      0 --:--:-- --:--:-- --:--:--  2241

trying https://registry.npmjs.org/cli-boxes/-/cli-boxes-1.0.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1875  100  1875    0     0  12842      0 --:--:-- --:--:-- --:--:-- 12842
building '/nix/store/32wjqfjppjicazaivs4pi2s73zxr7k79-cliclopts-1.1.1.tgz.drv'...
building '/nix/store/s5l1f3zhvys63rkv6pnlqzfnwsjyf9xk-codecs-1.2.1.tgz.drv'...

trying https://registry.npmjs.org/cli-truncate/-/cli-truncate-1.1.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  2338  100  2338    0     0  15797      0 --:--:-- --:--:-- --:--:-- 15904

trying https://registry.npmjs.org/cliclopts/-/cliclopts-1.1.1.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
building '/nix/store/ay9xcz2xfdrdv39pd96vfgdmfa6g8n7p-codecs-2.0.0.tgz.drv'...
100 17396  100 17396    0     0   106k      0 --:--:-- --:--:-- --:--:--  106k

trying https://registry.npmjs.org/codecs/-/codecs-1.2.1.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  2470  100  2470    0     0  18712      0 --:--:-- --:--:-- --:--:-- 18712
building '/nix/store/nkxfzc01da38kb6mrs7qmpkywqrj7xir-configstore-3.1.2.tgz.drv'...
building '/nix/store/2sslgpzp4lrh7gq9ik8wyqk6jlq891ng-connections-1.4.2.tgz.drv'...

trying https://registry.npmjs.org/codecs/-/codecs-2.0.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  2404  100  2404    0     0  16929      0 --:--:-- --:--:-- --:--:-- 16929
building '/nix/store/8wyhazcbrffb05z18b9aili8rrxwffhv-content-types-0.1.0.tgz.drv'...

trying https://registry.npmjs.org/configstore/-/configstore-3.1.2.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://registry.npmjs.org/connections/-/connections-1.4.2.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  3080  100  3080    0     0  12320      0 --:--:-- --:--:-- --:--:-- 12270
building '/nix/store/0m0l52xaigi92z6kcranv31anyhzdwrj-corsify-2.1.0.tgz.drv'...
100  2053  100  2053    0     0   8887      0 --:--:-- --:--:-- --:--:--  8887

trying https://registry.npmjs.org/content-types/-/content-types-0.1.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  2160  100  2160    0     0   9432      0 --:--:-- --:--:-- --:--:--  9432
building '/nix/store/7k4na3yb74jrh0bklc47vrr9mxdxbfkr-count-trailing-zeros-1.0.1.tgz.drv'...
building '/nix/store/0w1zkk75m2vgc2c4brh0qc3fpmky57h3-crypto-random-string-1.0.0.tgz.drv'...

trying https://registry.npmjs.org/corsify/-/corsify-2.1.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://registry.npmjs.org/count-trailing-zeros/-/count-trailing-zeros-1.0.1.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  3153  100  3153    0     0   3611      0 --:--:-- --:--:-- --:--:--  3607
building '/nix/store/yhnds4bnyh1c561fjg8q0gi7v35zmpi2-dat-13.13.1.tgz.drv'...
100  1995  100  1995    0     0  14250      0 --:--:-- --:--:-- --:--:-- 14250

trying https://registry.npmjs.org/crypto-random-string/-/crypto-random-string-1.0.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1818  100  1818    0     0  15024      0 --:--:-- --:--:-- --:--:-- 15024
building '/nix/store/g9083zli2q45lc133a56459l9djrpjp5-dat-dns-3.2.1.tgz.drv'...
building '/nix/store/v3z6vgr50bb730pjf1p63lyc197xmy8j-dat-doctor-2.1.2.tgz.drv'...

trying https://registry.npmjs.org/dat/-/dat-13.13.1.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://registry.npmjs.org/dat-dns/-/dat-dns-3.2.1.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  5799  100  5799    0     0  34724      0 --:--:-- --:--:-- --:--:-- 34724
building '/nix/store/b7zpyz83qa68p3awdva9nka8ycrhlm2g-dat-encoding-5.0.1.tgz.drv'...

trying https://registry.npmjs.org/dat-doctor/-/dat-doctor-2.1.2.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://registry.npmjs.org/dat-encoding/-/dat-encoding-5.0.1.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 43264  100 43264    0     0  39011      0  0:00:01  0:00:01 --:--:-- 38976
building '/nix/store/qrfr70f85lcn1nj85qrwwrp5ph21b8gw-dat-ignore-2.1.2.tgz.drv'...

trying https://registry.npmjs.org/dat-ignore/-/dat-ignore-2.1.2.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  4051  100  4051    0     0  31403      0 --:--:-- --:--:-- --:--:-- 31403
building '/nix/store/d0kgzmspwj091wsx96vrzc4mb82vd6hz-dat-json-1.0.3.tgz.drv'...
100  5785  100  5785    0     0   6485      0 --:--:-- --:--:-- --:--:--  6478
building '/nix/store/gl8awgjsap79dvs8m8asd6v2qcbzbdzl-dat-link-resolve-2.3.0.tgz.drv'...
100  1867  100  1867    0     0   2016      0 --:--:-- --:--:-- --:--:--  2014
building '/nix/store/a0dc4jc159zbvprq1nikwak62w9d0zya-dat-log-1.2.0.tgz.drv'...

trying https://registry.npmjs.org/dat-json/-/dat-json-1.0.3.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://registry.npmjs.org/dat-link-resolve/-/dat-link-resolve-2.3.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://registry.npmjs.org/dat-log/-/dat-log-1.2.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  3246  100  3246    0     0   3722      0 --:--:-- --:--:-- --:--:--  3722
building '/nix/store/haaf0vdmqx0miih28a1sn6ff7wqg0lbx-dat-node-3.5.15.tgz.drv'...
100  3867  100  3867    0     0   4598      0 --:--:-- --:--:-- --:--:--  4603
building '/nix/store/sg0rnznqcbxvwyw7ji2xwk32ra2yw3l3-dat-registry-4.0.1.tgz.drv'...
100  3369  100  3369    0     0   3841      0 --:--:-- --:--:-- --:--:--  3837
building '/nix/store/qgxj7x46jgx9qdwah036z3479cjkdxlc-dat-secret-storage-4.0.1.tgz.drv'...

trying https://registry.npmjs.org/dat-node/-/dat-node-3.5.15.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://registry.npmjs.org/dat-registry/-/dat-registry-4.0.1.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://registry.npmjs.org/dat-secret-storage/-/dat-secret-storage-4.0.1.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  3230  100  3230    0     0  20838      0 --:--:-- --:--:-- --:--:-- 20838
building '/nix/store/pbsls1nvszhkr9y0gmk2zcc1qkqxbpln-dat-storage-1.1.1.tgz.drv'...
100  2429  100  2429    0     0  17860      0 --:--:-- --:--:-- --:--:-- 17860
building '/nix/store/yzah8fpw62xcvim22zaf9c5pw962nays-dat-swarm-defaults-1.0.2.tgz.drv'...

trying https://registry.npmjs.org/dat-storage/-/dat-storage-1.1.1.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  3231  100  3231    0     0  25440      0 --:--:-- --:--:-- --:--:-- 25242
building '/nix/store/97jf7qri3n7hjqi4r5mqcnq386h0ff81-diffy-2.1.0.tgz.drv'...

trying https://registry.npmjs.org/dat-swarm-defaults/-/dat-swarm-defaults-1.0.2.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  2226  100  2226    0     0  17951      0 --:--:-- --:--:-- --:--:-- 17951
building '/nix/store/zgb0ww824czq72agiqc0inxxd51k6k94-directory-index-html-2.1.0.tgz.drv'...

trying https://registry.npmjs.org/diffy/-/diffy-2.1.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 22595  100 22595    0     0  20355      0  0:00:01  0:00:01 --:--:-- 20374
building '/nix/store/2ljizsqc92s8brv02rwww6nv0pjlcy84-discovery-channel-5.5.1.tgz.drv'...
100  4164  100  4164    0     0  21687      0 --:--:-- --:--:-- --:--:-- 21687

trying https://registry.npmjs.org/directory-index-html/-/directory-index-html-2.1.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
building '/nix/store/n7k705sqlgmg2cq9pz9zxis3fq0ih7nw-discovery-swarm-5.1.4.tgz.drv'...
100  151k  100  151k    0     0   209k      0 --:--:-- --:--:-- --:--:--  208k

trying https://registry.npmjs.org/discovery-channel/-/discovery-channel-5.5.1.tgz
building '/nix/store/2bbj2kpgv755l7am9k9drpmi49dh0065-dns-discovery-6.2.3.tgz.drv'...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://registry.npmjs.org/discovery-swarm/-/discovery-swarm-5.1.4.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://registry.npmjs.org/dns-discovery/-/dns-discovery-6.2.3.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  4662  100  4662    0     0  10892      0 --:--:-- --:--:-- --:--:-- 10892
building '/nix/store/r39ffrqrq71b9grql42a8a3v4ks0q6gp-dns-packet-4.2.0.tgz.drv'...
100  7639  100  7639    0     0  24562      0 --:--:-- --:--:-- --:--:-- 24562
building '/nix/store/4r8sm3adi26bzk880fqgb1v5v7k62lzc-dns-socket-3.0.0.tgz.drv'...
100 13444  100 13444    0     0  23020      0 --:--:-- --:--:-- --:--:-- 22981
building '/nix/store/i459qfgxgzv4annhchccw44r3ra05mik-dot-prop-4.2.0.tgz.drv'...

trying https://registry.npmjs.org/dns-packet/-/dns-packet-4.2.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://registry.npmjs.org/dns-socket/-/dns-socket-3.0.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://registry.npmjs.org/dot-prop/-/dot-prop-4.2.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  4055  100  4055    0     0  12832      0 --:--:-- --:--:-- --:--:-- 12791
building '/nix/store/ss00qnlfxyc7qg2nd1x0x8glw609wrf2-fast-bitfield-1.2.2.tgz.drv'...
100  8993  100  8993    0     0  19423      0 --:--:-- --:--:-- --:--:-- 19381
100  2466  100  2466    0     0  12454      0 --:--:-- --:--:-- --:--:-- 12454
building '/nix/store/rmqawhqvqkiywx9334m96kscvrv94s3p-fast-json-stable-stringify-2.1.0.tgz.drv'...
building '/nix/store/khzdf9inmi7aviqskp8s44slws5ipzwi-fd-lock-1.0.2.tgz.drv'...

trying https://registry.npmjs.org/fast-bitfield/-/fast-bitfield-1.2.2.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://registry.npmjs.org/fast-json-stable-stringify/-/fast-json-stable-stringify-2.1.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  6318  100  6318    0     0  32735      0 --:--:-- --:--:-- --:--:-- 32735
building '/nix/store/6c0hpdbm7gr4bfp69vyqqd9af0zk5i36-fd-read-stream-1.1.0.tgz.drv'...

trying https://registry.npmjs.org/fd-lock/-/fd-lock-1.0.2.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  5202  100  5202    0     0   4959      0  0:00:01  0:00:01 --:--:--  4959
building '/nix/store/16q3dbg4p3c2p4yb8h58biwqxp1wdpbd-flat-tree-1.6.0.tgz.drv'...
100  215k  100  215k    0     0   301k      0 --:--:-- --:--:-- --:--:--  300k
building '/nix/store/fsl9mq4maix3chm6xcw9cm2l6bjdxnwc-global-dirs-0.1.1.tgz.drv'...

trying https://registry.npmjs.org/fd-read-stream/-/fd-read-stream-1.1.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  2118  100  2118    0     0  15347      0 --:--:-- --:--:-- --:--:-- 15347

trying https://registry.npmjs.org/flat-tree/-/flat-tree-1.6.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  3887  100  3887    0     0  18421      0 --:--:-- --:--:-- --:--:-- 18421
building '/nix/store/simp3x22i0gb3z3ydnkwmyc5kfijdnhg-http-methods-0.1.0.tgz.drv'...
building '/nix/store/h32b68bxyd2li7cw976dj0yp4wvy77vw-hypercore-7.7.1.tgz.drv'...

trying https://registry.npmjs.org/global-dirs/-/global-dirs-0.1.1.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  2353  100  2353    0     0  12255      0 --:--:-- --:--:-- --:--:-- 12255
building '/nix/store/00a94s7ma2swihp9f4ibm4g5zfs15c48-hypercore-crypto-1.0.0.tgz.drv'...

trying https://registry.npmjs.org/http-methods/-/http-methods-0.1.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://registry.npmjs.org/hypercore/-/hypercore-7.7.1.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  2660  100  2660    0     0  19416      0 --:--:-- --:--:-- --:--:-- 19416
building '/nix/store/94j71qhy70ndpjjfv50880kgi487zvqy-hypercore-protocol-6.12.0.tgz.drv'...
100 45213  100 45213    0     0   294k      0 --:--:-- --:--:-- --:--:--  294k
building '/nix/store/q4cgiqxnvwkriz59pvvyiniaf06h3pyj-hyperdrive-9.16.0.tgz.drv'...

trying https://registry.npmjs.org/hypercore-crypto/-/hypercore-crypto-1.0.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  2744  100  2744    0     0  22866      0 --:--:-- --:--:-- --:--:-- 22866

trying https://registry.npmjs.org/hypercore-protocol/-/hypercore-protocol-6.12.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 12746  100 12746    0     0    98k      0 --:--:-- --:--:-- --:--:--   98k
building '/nix/store/w8qz7yaa6idcc87s0drq9phz6zcg35k2-hyperdrive-http-4.4.0.tgz.drv'...
building '/nix/store/pifpb41rxxklbxyd6hw6yp14wnf6xwn0-hyperdrive-network-speed-2.1.0.tgz.drv'...

trying https://registry.npmjs.org/hyperdrive/-/hyperdrive-9.16.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 15113  100 15113    0     0   111k      0 --:--:-- --:--:-- --:--:--  111k

trying https://registry.npmjs.org/hyperdrive-http/-/hyperdrive-http-4.4.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  6154  100  6154    0     0    814      0  0:00:07  0:00:07 --:--:--   814
building '/nix/store/qikxvik62f6m8ba4rz7gqm0byy8i3vbi-import-lazy-2.1.0.tgz.drv'...
building '/nix/store/62x1v8j0ajmb0mdsn2cil2vkp1qh298b-inspect-custom-symbol-1.1.1.tgz.drv'...

trying https://registry.npmjs.org/hyperdrive-network-speed/-/hyperdrive-network-speed-2.1.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  2859  100  2859    0     0  15708      0 --:--:-- --:--:-- --:--:-- 15708
building '/nix/store/dzlwlnnzf4w41w6wkhm85ln2j9zab41z-is-ci-1.2.1.tgz.drv'...

trying https://registry.npmjs.org/import-lazy/-/import-lazy-2.1.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://registry.npmjs.org/inspect-custom-symbol/-/inspect-custom-symbol-1.1.1.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  2293  100  2293    0     0  17503      0 --:--:-- --:--:-- --:--:-- 17503
building '/nix/store/6mrf9jvqpyrz6j8y8k4j8wqaam8kv21d-is-installed-globally-0.1.0.tgz.drv'...

trying https://registry.npmjs.org/is-ci/-/is-ci-1.2.1.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1413  100  1413    0     0   9116      0 --:--:-- --:--:-- --:--:--  9116
building '/nix/store/yrr4h80kz60ni3b5nc07jx153bwlfrzc-is-options-1.0.1.tgz.drv'...
100  1932  100  1932    0     0  14976      0 --:--:-- --:--:-- --:--:-- 14976
building '/nix/store/gl48x7wmnyw5f5csnfrrfv8gsn541bk8-is-string-1.0.4.tgz.drv'...

trying https://registry.npmjs.org/is-installed-globally/-/is-installed-globally-0.1.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1630  100  1630    0     0  12635      0 --:--:-- --:--:-- --:--:-- 12635
building '/nix/store/7clnaipawsqlrawqxlk89a2w7z4d4q30-iterators-0.1.0.tgz.drv'...

trying https://registry.npmjs.org/is-options/-/is-options-1.0.1.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://registry.npmjs.org/is-string/-/is-string-1.0.4.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1693  100  1693    0     0  12825      0 --:--:-- --:--:-- --:--:-- 12825
building '/nix/store/70sflmh0k4xszr7nlb80cwg7rwrr40dz-k-bucket-3.3.1.tgz.drv'...
100  7097  100  7097    0     0  51427      0 --:--:-- --:--:-- --:--:-- 51427
building '/nix/store/k501lvvpr30indkz25aqcmicgcgqbzhx-k-bucket-4.0.1.tgz.drv'...

trying https://registry.npmjs.org/iterators/-/iterators-0.1.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  5861  100  5861    0     0  42165      0 --:--:-- --:--:-- --:--:-- 42471
building '/nix/store/0iihcdg9125sc7is8qq0f8wkx4k3159m-k-rpc-4.3.1.tgz.drv'...

trying https://registry.npmjs.org/k-bucket/-/k-bucket-3.3.1.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://registry.npmjs.org/k-bucket/-/k-bucket-4.0.1.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 13300  100 13300    0     0  78235      0 --:--:-- --:--:-- --:--:-- 78235
building '/nix/store/z3mbh0jgcvhv6xp6flv0lim20nkcyj8g-keypress-0.2.1.tgz.drv'...
100 13704  100 13704    0     0  85118      0 --:--:-- --:--:-- --:--:-- 85118

trying https://registry.npmjs.org/k-rpc/-/k-rpc-4.3.1.tgz
building '/nix/store/dj4mr57khgzx3ap7imz23iy4cgk6s15b-last-one-wins-1.0.4.tgz.drv'...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  6081  100  6081    0     0  48261      0 --:--:-- --:--:-- --:--:-- 48261
building '/nix/store/c98kv42nfpa5v7pvr5c3g585rks465qh-latest-version-3.1.0.tgz.drv'...

trying https://registry.npmjs.org/keypress/-/keypress-0.2.1.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://registry.npmjs.org/last-one-wins/-/last-one-wins-1.0.4.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  5091  100  5091    0     0  40728      0 --:--:-- --:--:-- --:--:-- 40728
building '/nix/store/yd3n19drnq7rsby6ilfjigcv0y7cca57-length-prefixed-message-3.0.4.tgz.drv'...
100  2578  100  2578    0     0  18027      0 --:--:-- --:--:-- --:--:-- 18027
building '/nix/store/4gpzjdmind18qxjf5g18s06i8hnhhp57-lodash.throttle-4.1.1.tgz.drv'...

trying https://registry.npmjs.org/length-prefixed-message/-/length-prefixed-message-3.0.4.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://registry.npmjs.org/latest-version/-/latest-version-3.1.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://registry.npmjs.org/lodash.throttle/-/lodash.throttle-4.1.1.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1684  100  1684    0     0  13156      0 --:--:-- --:--:-- --:--:-- 13156
building '/nix/store/15rawpc9545ih2brwjdz04fh692k7glf-lru-3.1.0.tgz.drv'...
100  4288  100  4288    0     0  27844      0 --:--:-- --:--:-- --:--:-- 27844
100  5554  100  5554    0     0  36781      0 --:--:-- --:--:-- --:--:-- 36781
building '/nix/store/hf084wbzhd2n4zpni3xj77i3m86pbxm5-memory-pager-1.5.0.tgz.drv'...
building '/nix/store/1099h5dz9r5kn9rg5vn3izsdnmp1pc7r-menu-string-1.3.0.tgz.drv'...

trying https://registry.npmjs.org/lru/-/lru-3.1.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://registry.npmjs.org/memory-pager/-/memory-pager-1.5.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  4257  100  4257    0     0  29358      0 --:--:-- --:--:-- --:--:-- 29358
building '/nix/store/9aril8xj98641qsyyi5q7qwjvyzdzs1a-merkle-tree-stream-3.0.3.tgz.drv'...

trying https://registry.npmjs.org/menu-string/-/menu-string-1.3.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  3107  100  3107    0     0  19664      0 --:--:-- --:--:-- --:--:-- 19664
building '/nix/store/b3jfwh46spf183daa5bw0si6ig20bxxh-mirror-folder-3.0.0.tgz.drv'...
100  4658  100  4658    0     0  34250      0 --:--:-- --:--:-- --:--:-- 34250
building '/nix/store/sb67881nnkkz20ldq8dj4ara3wra22ma-multi-random-access-2.1.1.tgz.drv'...

trying https://registry.npmjs.org/merkle-tree-stream/-/merkle-tree-stream-3.0.3.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  3860  100  3860    0     0  26081      0 --:--:-- --:--:-- --:--:-- 26081
building '/nix/store/xs8rv2hx0l6a91a4fi2x6d193s7gsspc-multicast-dns-7.2.0.tgz.drv'...

trying https://registry.npmjs.org/mirror-folder/-/mirror-folder-3.0.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://registry.npmjs.org/multi-random-access/-/multi-random-access-2.1.1.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://registry.npmjs.org/multicast-dns/-/multicast-dns-7.2.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  5730  100  5730    0     0  29843      0 --:--:-- --:--:-- --:--:-- 29843
building '/nix/store/m47n32lb5075gs1pcc2mz51lgqgi4izs-mutexify-1.2.0.tgz.drv'...
100  5764  100  5764    0     0   6440      0 --:--:-- --:--:-- --:--:--  6433

trying https://registry.npmjs.org/mutexify/-/mutexify-1.2.0.tgz
building '/nix/store/ak6y26fs9zv87i08d6v26jbjvlvsz7lz-nanoassert-1.1.0.tgz.drv'...
100  4132  100  4132    0     0   4550      0 --:--:-- --:--:-- --:--:--  4545
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
building '/nix/store/v10a1kwimmdh6j5kz0nvw05viaafhnr8-nanobus-4.4.0.tgz.drv'...
100  2299  100  2299    0     0  16190      0 --:--:-- --:--:-- --:--:-- 16190
building '/nix/store/mavypf02xw50vkgbl7l0gzxrr08bczpg-nanoguard-1.2.2.tgz.drv'...

trying https://registry.npmjs.org/nanoassert/-/nanoassert-1.1.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://registry.npmjs.org/nanobus/-/nanobus-4.4.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1800  100  1800    0     0  13533      0 --:--:-- --:--:-- --:--:-- 13533

trying https://registry.npmjs.org/nanoguard/-/nanoguard-1.2.2.tgz
building '/nix/store/cpxpqsnkjzdjs4gvhl5rdv0rlrqzmm91-nanoscheduler-1.0.3.tgz.drv'...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  5463  100  5463    0     0  35245      0 --:--:-- --:--:-- --:--:-- 35245
building '/nix/store/gyha3ym0a8v1s7360lamzgllb6ylnwhr-nanotiming-7.3.1.tgz.drv'...
100  2379  100  2379    0     0  15250      0 --:--:-- --:--:-- --:--:-- 15250
building '/nix/store/g5z86gwdr486hv8n4zh85j4gzyiqynzx-napi-macros-1.8.2.tgz.drv'...

trying https://registry.npmjs.org/nanoscheduler/-/nanoscheduler-1.0.3.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://registry.npmjs.org/nanotiming/-/nanotiming-7.3.1.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  5744  100  5744    0     0  35900      0 --:--:-- --:--:-- --:--:-- 36125
building '/nix/store/jssp2ygkrw1fhvn6wq3b8awkpfwy6by0-napi-macros-2.0.0.tgz.drv'...

trying https://registry.npmjs.org/napi-macros/-/napi-macros-1.8.2.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  3181  100  3181    0     0  26957      0 --:--:-- --:--:-- --:--:-- 26957
building '/nix/store/s718k9l7vwrbnwhvik3dbh69hnwcw2s0-neat-input-1.10.0.tgz.drv'...
100  4618  100  4618    0     0  35251      0 --:--:-- --:--:-- --:--:-- 35251
building '/nix/store/rs8l35s8szpn598ka2fqx08cx0bfyip3-neat-log-2.4.0.tgz.drv'...

trying https://registry.npmjs.org/napi-macros/-/napi-macros-2.0.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://registry.npmjs.org/neat-input/-/neat-input-1.10.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  4634  100  4634    0     0  32633      0 --:--:-- --:--:-- --:--:-- 32633
building '/nix/store/vjmrxy3mzkl2xz77gf2gg0cy6g0mw7gd-neat-log-3.1.0.tgz.drv'...
100  4152  100  4152    0     0  30755      0 --:--:-- --:--:-- --:--:-- 30755
building '/nix/store/x884mjfm6lz05fzbmghl99yf3i9acwn5-neat-spinner-1.0.0.tgz.drv'...

trying https://registry.npmjs.org/neat-log/-/neat-log-2.4.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://registry.npmjs.org/neat-log/-/neat-log-3.1.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  3832  100  3832    0     0  27970      0 --:--:-- --:--:-- --:--:-- 27970
building '/nix/store/akwplng8y947sm59x56kdm5a1dz2hipy-neat-tasks-1.1.1.tgz.drv'...

trying https://registry.npmjs.org/neat-spinner/-/neat-spinner-1.0.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  2173  100  2173    0     0  15977      0 --:--:-- --:--:-- --:--:-- 15977
building '/nix/store/0axh4g1pyaxsi91b0rk9kfvxmnx3alyn-nets-3.2.0.tgz.drv'...

trying https://registry.npmjs.org/neat-tasks/-/neat-tasks-1.1.1.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://registry.npmjs.org/nets/-/nets-3.2.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  2985  100  2985    0     0  17558      0 --:--:-- --:--:-- --:--:-- 17558
building '/nix/store/zrclqr7zbzi71wgrbyv47paqfjwcjwgm-node-gyp-build-3.9.0.tgz.drv'...
100  4610  100  4610    0     0   5168      0 --:--:-- --:--:-- --:--:--  5162
building '/nix/store/bz36ahs06kykdsd7qlsk78ah80zf8l6i-node-gyp-build-4.2.0.tgz.drv'...

trying https://registry.npmjs.org/node-gyp-build/-/node-gyp-build-3.9.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  3764  100  3764    0     0  28953      0 --:--:-- --:--:-- --:--:-- 28953
building '/nix/store/s8gc0n99saa70wlkgmcl2gs9vjs38dhg-package-json-4.0.1.tgz.drv'...
100  3903  100  3903    0     0   4481      0 --:--:-- --:--:-- --:--:--  4475

trying https://registry.npmjs.org/node-gyp-build/-/node-gyp-build-4.2.0.tgz
building '/nix/store/6rsapfhq72xvsxkgava8f87cy5v7swqm-parse-headers-2.0.3.tgz.drv'...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  4636  100  4636    0     0  31753      0 --:--:-- --:--:-- --:--:-- 31753
building '/nix/store/jvgpxzcdh0xgwd9mmiiwyjj638zdv1cx-pinpointDependencies.js.drv'...

trying https://registry.npmjs.org/package-json/-/package-json-4.0.1.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
building '/nix/store/xzksnak1xmkpr35xjzp4xd59f327i3lr-prettier-bytes-1.0.4.tgz.drv'...
100  2715  100  2715    0     0  21895      0 --:--:-- --:--:-- --:--:-- 22073

trying https://registry.npmjs.org/parse-headers/-/parse-headers-2.0.3.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
building '/nix/store/afi1mnms0z23zzw9hzj726zhl0l8grii-pretty-hash-1.0.1.tgz.drv'...
100  6754  100  6754    0     0  52356      0 --:--:-- --:--:-- --:--:-- 51953
building '/nix/store/9y39bxq11hvdmzgwdm7985zc5mvx68ax-progress-string-1.2.2.tgz.drv'...

trying https://registry.npmjs.org/prettier-bytes/-/prettier-bytes-1.0.4.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://registry.npmjs.org/pretty-hash/-/pretty-hash-1.0.1.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  5080  100  5080    0     0  38484      0 --:--:-- --:--:-- --:--:-- 38484
building '/nix/store/8gkb058ddxvv1qgryhv8ymp58iffsrsc-protocol-buffers-encodings-1.1.0.tgz.drv'...

trying https://registry.npmjs.org/progress-string/-/progress-string-1.2.2.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  2819  100  2819    0     0  17084      0 --:--:-- --:--:-- --:--:-- 17084
building '/nix/store/9bk8pjl2sc54hlf90dfigvpqz1ads5i8-random-access-memory-3.1.1.tgz.drv'...

trying https://registry.npmjs.org/protocol-buffers-encodings/-/protocol-buffers-encodings-1.1.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  3670  100  3670    0     0  26402      0 --:--:-- --:--:-- --:--:-- 26402
building '/nix/store/24z9kd1f2xva75qg34f7w7xw1vws95mp-recursive-watch-1.1.4.tgz.drv'...

trying https://registry.npmjs.org/random-access-memory/-/random-access-memory-3.1.1.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  2889  100  2889    0     0  20202      0 --:--:-- --:--:-- --:--:-- 20202
building '/nix/store/awkvig7pwp5ismhdb50ivivq4sajy32r-remove-array-items-1.1.1.tgz.drv'...

trying https://registry.npmjs.org/recursive-watch/-/recursive-watch-1.1.4.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   742  100   742    0     0    885      0 --:--:-- --:--:-- --:--:--   884
building '/nix/store/7r91hgzqq1r6my2yr9mwbka6q09xdjmr-signed-varint-2.0.1.tgz.drv'...
100  2619  100  2619    0     0  19992      0 --:--:-- --:--:-- --:--:-- 20146
building '/nix/store/xckjrsq99djp7g6m1854aym2yz0gzy5r-siphash24-1.1.1.tgz.drv'...

trying https://registry.npmjs.org/remove-array-items/-/remove-array-items-1.1.1.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://registry.npmjs.org/signed-varint/-/signed-varint-2.0.1.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  2347  100  2347    0     0  18480      0 --:--:-- --:--:-- --:--:-- 18480
building '/nix/store/a0m0pslha20gr63hsdgahk7058ib0vcn-sodium-javascript-0.5.5.tgz.drv'...

trying https://registry.npmjs.org/siphash24/-/siphash24-1.1.1.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1845  100  1845    0     0  12812      0 --:--:-- --:--:-- --:--:-- 12812
building '/nix/store/91hjmgfw1zap2d7cp3y5k7p6b2m40wls-sodium-native-2.4.6.tgz.drv'...

trying https://registry.npmjs.org/sodium-javascript/-/sodium-javascript-0.5.5.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  5341  100  5341    0     0  23843      0 --:--:-- --:--:-- --:--:-- 23950
building '/nix/store/68dfg2gy6zjkbapjwr8bc2gjamzc9r8g-sodium-universal-2.0.0.tgz.drv'...

trying https://registry.npmjs.org/sodium-native/-/sodium-native-2.4.6.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 14313  100 14313    0     0  81788      0 --:--:-- --:--:-- --:--:-- 81788
building '/nix/store/pz6yfqgbpapv1zv9zf10xdwym0gnn4yr-sorted-array-functions-1.2.0.tgz.drv'...

trying https://registry.npmjs.org/sodium-universal/-/sodium-universal-2.0.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://registry.npmjs.org/sorted-array-functions/-/sorted-array-functions-1.2.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  2148  100  2148    0     0    962      0  0:00:02  0:00:02 --:--:--   962
building '/nix/store/sykahyzfyp9x8jy4rxdkk8caxqlfv02n-sorted-indexof-1.0.0.tgz.drv'...
100  3258  100  3258    0     0    964      0  0:00:03  0:00:03 --:--:--   964
building '/nix/store/3mq2dkp57qapgqdaz24hb09xx7skydr9-sparse-bitfield-3.0.3.tgz.drv'...

trying https://registry.npmjs.org/sorted-indexof/-/sorted-indexof-1.0.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://registry.npmjs.org/sparse-bitfield/-/sparse-bitfield-3.0.3.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  2041  100  2041    0     0   3638      0 --:--:-- --:--:-- --:--:--  3631
building '/nix/store/86118pwmkc2b8z2dmfwyxa5shplb2rni-speedometer-1.1.0.tgz.drv'...
100  3146  100  3146    0     0   6839      0 --:--:-- --:--:-- --:--:--  6839
building '/nix/store/a62y6affhls0vfpd5h9hlr005dksfnzl-stream-collector-1.0.1.tgz.drv'...

trying https://registry.npmjs.org/speedometer/-/speedometer-1.1.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://registry.npmjs.org/stream-collector/-/stream-collector-1.0.1.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1730  100  1730    0     0   5474      0 --:--:-- --:--:-- --:--:--  5457
building '/nix/store/p6by33fprwdy66cram5q7y0q1npxygbq-stream-parser-0.3.1.tgz.drv'...
100  2117  100  2117    0     0   6474      0 --:--:-- --:--:-- --:--:--  6454
building '/nix/store/vgiddk2h8h0hjzf05ss681syv4sk4n81-stream-shift-1.0.1.tgz.drv'...

trying https://registry.npmjs.org/stream-parser/-/stream-parser-0.3.1.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://registry.npmjs.org/stream-shift/-/stream-shift-1.0.1.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  7363  100  7363    0     0  18225      0 --:--:-- --:--:-- --:--:-- 18225
building '/nix/store/rwlrsldzr7ysxccj8clv7l43ccxcdph5-subcommand-2.1.1.tgz.drv'...
100  1844  100  1844    0     0   4359      0 --:--:-- --:--:-- --:--:--  4349
building '/nix/store/7vs25w9193vkyzbfykj4fcm5nd2c1g42-term-size-1.2.0.tgz.drv'...

trying https://registry.npmjs.org/subcommand/-/subcommand-2.1.1.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://registry.npmjs.org/term-size/-/term-size-1.2.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 10162  100 10162    0     0  43242      0 --:--:-- --:--:-- --:--:-- 43242
building '/nix/store/kr5ri9b9clig69rqg0q8mwrlxjjnj7nz-throttle-1.0.3.tgz.drv'...

trying https://registry.npmjs.org/throttle/-/throttle-1.0.3.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  4830  100  4830    0     0   4726      0  0:00:01  0:00:01 --:--:--  4726
building '/nix/store/fg3yw0az231q67lhn53fmwn3qx8wfxww-timeout-refresh-1.0.1.tgz.drv'...
100  3980  100  3980    0     0  10698      0 --:--:-- --:--:-- --:--:-- 10698
building '/nix/store/rm7y36mnfw5s8wwdkim8iqw04007an29-toiletdb-1.4.1.tgz.drv'...

trying https://registry.npmjs.org/timeout-refresh/-/timeout-refresh-1.0.1.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://registry.npmjs.org/toiletdb/-/toiletdb-1.4.1.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  2355  100  2355    0     0   6330      0 --:--:-- --:--:-- --:--:--  6313
building '/nix/store/41pzrapy96q621w6m97lxq966dmxrjks-township-client-1.3.2.tgz.drv'...

trying https://registry.npmjs.org/township-client/-/township-client-1.3.2.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  3023  100  3023    0     0   2895      0  0:00:01  0:00:01 --:--:--  2895
building '/nix/store/m897drabcrkvf0dhm4bzh89w2jg7jwp4-ttl-1.3.1.tgz.drv'...

trying https://registry.npmjs.org/ttl/-/ttl-1.3.1.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1569  100  1569    0     0  10530      0 --:--:-- --:--:-- --:--:-- 10530
building '/nix/store/mwrc4js1qmz86hpyvhsdmgg7z5gv5qna-uint64be-2.0.2.tgz.drv'...
100  5947  100  5947    0     0   5516      0  0:00:01  0:00:01 --:--:--  5516
building '/nix/store/9rpwf0n4mz83gwbypbp185c472b9ph1h-unique-string-1.0.0.tgz.drv'...

trying https://registry.npmjs.org/uint64be/-/uint64be-2.0.2.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://registry.npmjs.org/unique-string/-/unique-string-1.0.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  2240  100  2240    0     0   4676      0 --:--:-- --:--:-- --:--:--  4666
building '/nix/store/w9y1dlcws299kgisq39fan4ghaig166a-unixify-1.0.0.tgz.drv'...
100  1536  100  1536    0     0   5545      0 --:--:-- --:--:-- --:--:--  5545
building '/nix/store/8frhn8zg9l8rbxl287ycj9ljp2cvhk5d-unordered-array-remove-1.0.2.tgz.drv'...

trying https://registry.npmjs.org/unixify/-/unixify-1.0.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://registry.npmjs.org/unordered-array-remove/-/unordered-array-remove-1.0.2.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  2862  100  2862    0     0   8130      0 --:--:-- --:--:-- --:--:--  8153
building '/nix/store/65nqkjdg5r5lr3ivh8v60x2h0wim4h8b-unordered-set-1.1.0.tgz.drv'...
100  1788  100  1788    0     0   3947      0 --:--:-- --:--:-- --:--:--  3938
building '/nix/store/zzid033ag4cqh8kkxb094s7bf7h34lik-unordered-set-2.0.1.tgz.drv'...

trying https://registry.npmjs.org/unordered-set/-/unordered-set-1.1.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  2271  100  2271    0     0   6470      0 --:--:-- --:--:-- --:--:--  6488
building '/nix/store/kwicbqiiygac6mkiw5jphj2hkr8749x8-untildify-3.0.3.tgz.drv'...

trying https://registry.npmjs.org/unordered-set/-/unordered-set-2.0.1.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  2213  100  2213    0     0   6872      0 --:--:-- --:--:-- --:--:--  6894
building '/nix/store/526xp2g2m1arggp6qnmz94js6616nii3-update-notifier-2.5.0.tgz.drv'...

trying https://registry.npmjs.org/untildify/-/untildify-3.0.3.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://registry.npmjs.org/update-notifier/-/update-notifier-2.5.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1577  100  1577    0     0   5612      0 --:--:-- --:--:-- --:--:--  5612
building '/nix/store/wwpw2mrwjx8hma4wv7i51x2njr0akghf-utp-native-1.7.3.tgz.drv'...
100  5599  100  5599    0     0  15339      0 --:--:-- --:--:-- --:--:-- 15339
building '/nix/store/xhs3a0xl28kpb768pq45fa17j7bwd3qn-utp-native-2.1.5.tgz.drv'...

trying https://registry.npmjs.org/utp-native/-/utp-native-1.7.3.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://registry.npmjs.org/utp-native/-/utp-native-2.1.5.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 1051k  100 1051k    0     0   556k      0  0:00:01  0:00:01 --:--:--  556k
building '/nix/store/66jpwhjac6yhznjj5qmc43fff6ijxqb0-varint-3.0.1.tgz.drv'...

trying https://registry.npmjs.org/varint/-/varint-3.0.1.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  3411  100  3411    0     0  22149      0 --:--:-- --:--:-- --:--:-- 22149
building '/nix/store/jjsw110s7kp7smn6s9d0bjmk9d9dwjpq-varint-4.0.1.tgz.drv'...
100 4796k  100 4796k    0     0  1523k      0  0:00:03  0:00:03 --:--:-- 1523k
building '/nix/store/fh9928ndb34qjdr3ynvv3s34nj0ir8x6-varint-5.0.0.tgz.drv'...

trying https://registry.npmjs.org/varint/-/varint-4.0.1.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  3475  100  3475    0     0  18682      0 --:--:-- --:--:-- --:--:-- 18582
building '/nix/store/m65y664cxjap6r4zpbnqwdpkzarqi0yn-widest-line-2.0.1.tgz.drv'...

trying https://registry.npmjs.org/varint/-/varint-5.0.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  3531  100  3531    0     0  25773      0 --:--:-- --:--:-- --:--:-- 25773
building '/nix/store/zyr1k4m2arsvziavcfl7bm3n5rdk3lqi-write-file-atomic-2.4.3.tgz.drv'...

trying https://registry.npmjs.org/widest-line/-/widest-line-2.0.1.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1709  100  1709    0     0  10112      0 --:--:-- --:--:-- --:--:-- 10112
building '/nix/store/h8s65m2wfzrh1q7hfwjgkkd2vvzb54xk-xhr-2.5.0.tgz.drv'...

trying https://registry.npmjs.org/write-file-atomic/-/write-file-atomic-2.4.3.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  4495  100  4495    0     0  21103      0 --:--:-- --:--:-- --:--:-- 21103
building '/nix/store/wnf0mshkmvlsirc41fbzvc50jah7nlmd-xsalsa20-1.1.0.tgz.drv'...

trying https://registry.npmjs.org/xhr/-/xhr-2.5.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://registry.npmjs.org/xsalsa20/-/xsalsa20-1.1.0.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  7934  100  7934    0     0  25928      0 --:--:-- --:--:-- --:--:-- 25928
100  9576  100  9576    0     0  31192      0 --:--:-- --:--:-- --:--:-- 31192
100 11.4M  100 11.4M    0     0   592k      0  0:00:19  0:00:19 --:--:-- 1301k
building '/nix/store/4basbrdqc1p798662bml9ppz2wna3fca-node_node-gyp-build-4.2.0.drv'...
unpacking sources
patching sources
configuring
no configure script, doing nothing
building
installing
unpacking source archive /nix/store/q066079m577lfz91zl4kk0sfzr72pzfn-node-gyp-build-4.2.0.tgz
pinpointing versions of dependencies...
patching script interpreter paths in .
./node-gyp-build/bin.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/879mgm5i0has8bi67janh0dk1h1bxqnj-nodejs-10.17.0/bin/node"
./node-gyp-build/build-test.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/879mgm5i0has8bi67janh0dk1h1bxqnj-nodejs-10.17.0/bin/node"
./node-gyp-build/optional.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/879mgm5i0has8bi67janh0dk1h1bxqnj-nodejs-10.17.0/bin/node"
No package-lock.json file found, reconstructing...
npm WARN optional SKIPPING OPTIONAL DEPENDENCY: array-shuffle@^1.0.1 (node_modules/array-shuffle):
npm WARN optional SKIPPING OPTIONAL DEPENDENCY: request to https://registry.npmjs.org/array-shuffle failed: cache mode is 'only-if-cached' but no cached response available.
npm WARN optional SKIPPING OPTIONAL DEPENDENCY: standard@^14.0.0 (node_modules/standard):
npm WARN optional SKIPPING OPTIONAL DEPENDENCY: request to https://registry.npmjs.org/standard failed: cache mode is 'only-if-cached' but no cached response available.
npm WARN optional SKIPPING OPTIONAL DEPENDENCY: tape@^4.10.1 (node_modules/tape):
npm WARN optional SKIPPING OPTIONAL DEPENDENCY: request to https://registry.npmjs.org/tape failed: cache mode is 'only-if-cached' but no cached response available.

up to date in 6.079s
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/y7cq5szih80wgcf9wxyj9cydfbhg2cx1-node_node-gyp-build-4.2.0
patching script interpreter paths in /nix/store/y7cq5szih80wgcf9wxyj9cydfbhg2cx1-node_node-gyp-build-4.2.0
checking for references to /build/ in /nix/store/y7cq5szih80wgcf9wxyj9cydfbhg2cx1-node_node-gyp-build-4.2.0...
building '/nix/store/cbw6487wqdc9jg44i51v0vkra70hjwvi-node_dat-13.13.1.drv'...
unpacking sources
patching sources
configuring
no configure script, doing nothing
building
installing
unpacking source archive /nix/store/sb3b3wif04vzwzc5sgh23jnc3clqb1z8-dat-13.13.1.tgz
unpacking source archive /nix/store/jw57n7cpqawf5mhw7lbas4lz3sn0diq6-abstract-random-access-1.1.2.tgz
unpacking source archive /nix/store/1r6qbgyf23syw02lqwm10ym8iv71gwjz-ajv-6.10.2.tgz
unpacking source archive /nix/store/whzcbwpk7icjwp6dch3ig1lpz2xsaism-ansi-align-2.0.0.tgz
unpacking source archive /nix/store/c7hhskcrzw8gqz0s5dfkv0biqilbsi7h-ansi-diff-1.1.1.tgz
unpacking source archive /nix/store/csk5c1n1lwi1nmvjzxzzg89dyzvdlm17-ansi-regex-3.0.0.tgz
unpacking source archive /nix/store/xpvlnhk9xxscna10jsryw7ma5f3l15m5-ansi-split-1.0.1.tgz
unpacking source archive /nix/store/03kmg89247yjd52b2c4jhsm37rs703rn-ansi-styles-3.2.1.tgz
unpacking source archive /nix/store/xbg2c1z2gpcprriy60bnpak9gwzgj3vf-anymatch-2.0.0.tgz
unpacking source archive /nix/store/zvbjc1qcd9jbh9l1mnzbk0jd04vzs514-ap-0.1.0.tgz
unpacking source archive /nix/store/g84nqkhm9ax1rg2hk7majvm5c3ryx6ph-append-tree-2.4.4.tgz
unpacking source archive /nix/store/nl0h10zy5f1zlnzmk3wmhi2rl6h6pjcj-process-nextick-args-1.0.7.tgz
unpacking source archive /nix/store/g0phad04967k2n7zj1wn13xs45n34aj8-varint-5.0.0.tgz
unpacking source archive /nix/store/bgk9c0c5l3x0xq51p13rh84i615wq36j-arr-diff-4.0.0.tgz
unpacking source archive /nix/store/4dwai7g0z460qmlvb6j1s5nnzpnrr6g8-arr-flatten-1.1.0.tgz
unpacking source archive /nix/store/6wd90dpa267fk7ykgzjf7x8xwvi0n0ch-arr-union-3.1.0.tgz
unpacking source archive /nix/store/d276lgklvzhiy26saa7shz424k534jd2-array-lru-1.1.1.tgz
unpacking source archive /nix/store/hq1lxyyhdfbk255nnfnxi423695vlnbz-array-unique-0.3.2.tgz
unpacking source archive /nix/store/yr3qa1vis2wfbcw8874fi8rqnhrczkc1-asn1-0.2.4.tgz
unpacking source archive /nix/store/5491y092lgpnr7w847mp4nzfvp1vpnns-assert-plus-1.0.0.tgz
unpacking source archive /nix/store/f53rbhi2q1gnhy87683wmb735m899xva-assign-symbols-1.0.0.tgz
unpacking source archive /nix/store/14gy2czx4pyggd02867rzai2b28fzhpk-async-0.9.2.tgz
unpacking source archive /nix/store/n66ky048clbx6kilz6q3wms4pgbs0a76-asynckit-0.4.0.tgz
unpacking source archive /nix/store/f8zax6azfb1varp7hlqpg1c660bcbd73-atob-2.1.2.tgz
unpacking source archive /nix/store/3h0n3n8s94wjw04h6jdv3h9b7m79x2pl-atomic-batcher-1.0.2.tgz
unpacking source archive /nix/store/g7jrx0mfvsfb4knsrn3xdg2gy44k93cz-aws-sign2-0.7.0.tgz
unpacking source archive /nix/store/mcmqv5ddv3ny3dpkj38g2189l9b3ln08-aws4-1.9.0.tgz
unpacking source archive /nix/store/bzhvbfy2rbvskss7456ywd8f54qmnnyj-balanced-match-1.0.0.tgz
unpacking source archive /nix/store/2m0a2ndp7qmvpfvqh32v0ck4m8g7fwg3-base-0.11.2.tgz
unpacking source archive /nix/store/snx7isj4kkqbkcayhnagmwfrl6ds4ywj-define-property-1.0.0.tgz
unpacking source archive /nix/store/5qlhrr62sjj0zqj75121lzj8zhlfag8x-bcrypt-pbkdf-1.0.2.tgz
unpacking source archive /nix/store/jhgrm5bpbpl3lijm7a75gmvnr4nh81l2-bencode-1.0.0.tgz
unpacking source archive /nix/store/0g3akr3k5zjc2hp78n1279k4xm6dkivd-bitfield-rle-2.2.1.tgz
unpacking source archive /nix/store/cvsa3lwgxbi7s4av01agk26bj2i2f6s5-varint-4.0.1.tgz
unpacking source archive /nix/store/l2qwy7mnm0pg2xr1hjav11qj82ls02fk-bittorrent-dht-7.10.0.tgz
unpacking source archive /nix/store/v74gjb9fai7viwz81hx8dwbdlf0hh5m1-debug-3.2.6.tgz
unpacking source archive /nix/store/5s0ki7szjh987gvgbylzmsxv47wcwgrq-blake2b-2.1.3.tgz
unpacking source archive /nix/store/mp886mpsppkl20fllr4dc9qq6hr2awr7-blake2b-wasm-1.1.7.tgz
unpacking source archive /nix/store/w1w5nwyigwgiyk2czyqpwppx0x7cnni4-body-0.1.0.tgz
unpacking source archive /nix/store/74pqviwa7man1dl0biy29jwgfvrbdi9p-boxen-1.3.0.tgz
unpacking source archive /nix/store/x5jga3jrdl6cprja3w53cd3jrss6w28w-brace-expansion-1.1.11.tgz
unpacking source archive /nix/store/mj8lv11zb2yk6d45m0bqf032zmz8fkd4-braces-2.3.2.tgz
unpacking source archive /nix/store/aj629667z1iplzia8a21srcqcl2ngw57-extend-shallow-2.0.1.tgz
unpacking source archive /nix/store/ipb2r1nn1ga0dfh1l3b9j58psdymr9lr-buffer-alloc-1.2.0.tgz
unpacking source archive /nix/store/bvvv7nj22i41x6vdlswcdxkfh41pcfrg-buffer-alloc-unsafe-1.1.0.tgz
unpacking source archive /nix/store/dwqbdrvgmphycvijk3007qp9hywx765x-buffer-equals-1.0.4.tgz
unpacking source archive /nix/store/8wms8gz89fww6lb9kxv5l51r8lys54d5-buffer-fill-1.0.0.tgz
unpacking source archive /nix/store/2ddj0jv3ylzpmz857nkgvhk38663ixmj-buffer-from-1.1.1.tgz
unpacking source archive /nix/store/gqghpqz1z6kiw7chm4pkvkia6krvpvsl-bulk-write-stream-1.1.4.tgz
unpacking source archive /nix/store/zp41s45yrv6a5hnmz04fx1490dwpad2r-bytes-3.1.0.tgz
unpacking source archive /nix/store/q36bsrnpp73ldcgqchm4gbyq9azf486y-cache-base-1.0.1.tgz
unpacking source archive /nix/store/qxsrjn7l7pf3n49l1cp543cbqbs8gxz9-call-me-maybe-1.0.1.tgz
unpacking source archive /nix/store/nph18wy1kd74w3wdgbkw6y3gas5rxycx-camelcase-4.1.0.tgz
unpacking source archive /nix/store/p6rxmp11gzkah9wk3b8d934q663lh3pd-capture-stack-trace-1.0.1.tgz
unpacking source archive /nix/store/7f6slvqx5ny5dmn2xrs5c8fc65ag4jhw-caseless-0.12.0.tgz
unpacking source archive /nix/store/pxw9nmkd3jyx7sdbkwd509i2y1sq4hsg-chalk-2.4.2.tgz
unpacking source archive /nix/store/gqq76z6wrs629h6aj0cna13y0nrfn3sa-chrome-dgram-3.0.4.tgz
unpacking source archive /nix/store/wyii9mmra09csfy7dp6wj5yc4zzfpv5h-chrome-dns-1.0.1.tgz
unpacking source archive /nix/store/zlkhy083k3cii5x0xp38g806r1gc0iry-chrome-net-3.3.3.tgz
unpacking source archive /nix/store/0pviy0d7c63m67alpww8y4k95r51wzjj-ci-info-1.6.0.tgz
unpacking source archive /nix/store/3lack7vzrkjzcgway2bfvfq4qbrffada-circular-append-file-1.0.1.tgz
unpacking source archive /nix/store/q1yy192nxns2dgj4gw478yid3lr7r8qw-class-utils-0.3.6.tgz
unpacking source archive /nix/store/f13s5dfl0dpnw199f73sp92snhd0m4y2-define-property-0.2.5.tgz
unpacking source archive /nix/store/0y1k2ijz2zl37wyf59l2nbiid48yizcz-is-accessor-descriptor-0.1.6.tgz
unpacking source archive /nix/store/qzyzkhzi41h719dgsf2pyd6f6abzxrii-kind-of-3.2.2.tgz
unpacking source archive /nix/store/q3knxv2zzbflx23jvh2iwjkbai5769x5-is-data-descriptor-0.1.4.tgz
unpacking source archive /nix/store/qzyzkhzi41h719dgsf2pyd6f6abzxrii-kind-of-3.2.2.tgz
unpacking source archive /nix/store/dgdm8q03x6rpsmyd166yjdfrvrq09q4h-is-descriptor-0.1.6.tgz
unpacking source archive /nix/store/yp6ciididizmrslxjpg2w8f5ngnyx81s-kind-of-5.1.0.tgz
unpacking source archive /nix/store/ykjimmniy3azrjk36yvazvsc7clvfspa-cli-boxes-1.0.0.tgz
unpacking source archive /nix/store/4dyh5fd9vh4vbcvmq9f12fwqzbbxrazb-cli-spinners-1.3.1.tgz
unpacking source archive /nix/store/7s3pa395r212j9c17mci5mzs2rajnsdx-cli-truncate-1.1.0.tgz
unpacking source archive /nix/store/a3s3ll009vzvxl2m08ic1mf9qhcswkyj-cliclopts-1.1.1.tgz
unpacking source archive /nix/store/ivnzv0klkjyafa0gfw7v2fp946hzy3i6-codecs-1.2.1.tgz
unpacking source archive /nix/store/gilx50rwrjiahwsj96pk8pgmjw20lnn2-collection-visit-1.0.0.tgz
unpacking source archive /nix/store/5hkvvgzr3vmwq1c8fsdhbabnyymk0gds-color-convert-1.9.3.tgz
unpacking source archive /nix/store/2jnhbp500dvwr0r6017s4zxs8l368sfl-color-name-1.1.3.tgz
unpacking source archive /nix/store/25sxkx913fkd5ip5pab7aw4yy3knmc57-colors-1.4.0.tgz
unpacking source archive /nix/store/w8z0ql2xqw7r8xy27faiyd2ly4244fv9-combined-stream-1.0.8.tgz
unpacking source archive /nix/store/kn9nw3mkgdhsq715xpaivviclb9iyw66-component-emitter-1.3.0.tgz
unpacking source archive /nix/store/v538mdl3px04xxhxjxkz2v9sq2psdna9-concat-map-0.0.1.tgz
unpacking source archive /nix/store/spfsxrv93sbd5k3blknlcsc0g2amrn3x-concat-stream-1.6.2.tgz
unpacking source archive /nix/store/j4mfshv43cl3f1y3xm8ylb8mb42crbzh-configstore-3.1.2.tgz
unpacking source archive /nix/store/170m35sqkyjhgalycdz02b6y9l23hdjz-connections-1.4.2.tgz
unpacking source archive /nix/store/b60gf6qad0dn3b5yn8malix7328fdd37-content-types-0.1.0.tgz
unpacking source archive /nix/store/7k5n5nafb68hb81fqdp0fs1ydsn9gxri-copy-descriptor-0.1.1.tgz
unpacking source archive /nix/store/1im5r97nmkjzvy0d9yavg8pqjmva0a4k-core-util-is-1.0.2.tgz
unpacking source archive /nix/store/f58h70n7i28nlmyvzcdsa0jdbfdrd1pz-corsify-2.1.0.tgz
unpacking source archive /nix/store/4vnja8xf36rq0qfif803pbczvvbcvwkw-count-trailing-zeros-1.0.1.tgz
unpacking source archive /nix/store/hz73pbfr6dqp3zps6m0s6s7szycrajpm-create-error-class-3.0.2.tgz
unpacking source archive /nix/store/kzc57slc77qnxw3s1yay5c7jpxp8dddh-cross-spawn-5.1.0.tgz
unpacking source archive /nix/store/l910p14ffain3dwmmkmh271wxdx2ffcy-crypto-random-string-1.0.0.tgz
unpacking source archive /nix/store/2nxscnniz2ll0xgv4sifjwgfj2xjgxjf-cycle-1.0.3.tgz
unpacking source archive /nix/store/1a1y5cdhkbk798cmrc7yxxr8zsrhs1wf-dashdash-1.14.1.tgz
unpacking source archive /nix/store/ip1ga139can4xff5svssfncpcgzpn09f-dat-dns-3.2.1.tgz
unpacking source archive /nix/store/s44q50fx5qrq1i7rksmsfzg5y27jihcb-dat-doctor-2.1.2.tgz
unpacking source archive /nix/store/5zfsy5vdgbflkdh4dlvp57y1l02nraa3-dat-encoding-5.0.1.tgz
unpacking source archive /nix/store/0v51m7fs10syzcpmz6162if83hxilf7i-dat-ignore-2.1.2.tgz
unpacking source archive /nix/store/0x6md1dc6ypfg3nwv9127cmh5jb5619q-dat-json-1.0.3.tgz
unpacking source archive /nix/store/vak34vca1ayirivq9vmdm1xh596rr92f-dat-link-resolve-2.3.0.tgz
unpacking source archive /nix/store/v7invxs8r24rjbvw9kjaqihw0y8qh7p5-dat-log-1.2.0.tgz
unpacking source archive /nix/store/gm8l1jksnrhpjwv9sd38rja6qxmb026j-neat-log-2.4.0.tgz
unpacking source archive /nix/store/g8lv1rz788z3yfb9ry7qcf6jch93qkr1-dat-node-3.5.15.tgz
unpacking source archive /nix/store/zs0qamn3rr7rb1dibml5cf799wf1wh9l-dat-registry-4.0.1.tgz
unpacking source archive /nix/store/ajchq00805wnh3ysdxvrd9asqgr8awx4-dat-secret-storage-4.0.1.tgz
unpacking source archive /nix/store/ir6r2zwbjq0ns8igfpg2saasa2hw8h22-dat-storage-1.1.1.tgz
unpacking source archive /nix/store/vlmyn59j8lg0i9j63qmy6vsgcm67a4sn-dat-swarm-defaults-1.0.2.tgz
unpacking source archive /nix/store/wpqlb2ybanmh3qm24i07l1cgwjnjdj1f-debug-4.1.1.tgz
unpacking source archive /nix/store/d75g3gi97mnfzyfzsh5kyffcbrh5qy94-decode-uri-component-0.2.0.tgz
unpacking source archive /nix/store/jyr0jzg6bycbfkq0x04yc95i489x8pb6-decompress-response-4.2.1.tgz
unpacking source archive /nix/store/zhr3fc6lny4xdw8gfka51w3hkwsqpcqf-deep-equal-0.2.2.tgz
unpacking source archive /nix/store/xfanygpw7lp4c7dlaprq7rrf6bnyl7p1-deep-extend-0.6.0.tgz
unpacking source archive /nix/store/0di34pavvsk0naa03ll387va3573fbm1-define-property-2.0.2.tgz
unpacking source archive /nix/store/0a6gsm39162g8gjfbcsswvl76cn7yhaa-delayed-stream-1.0.0.tgz
unpacking source archive /nix/store/mayzykknc5bf1jny9k89i9w5d6y5yji6-diffy-2.1.0.tgz
unpacking source archive /nix/store/7j4qh2kd5sw23xqwpm0dhf2dbj9s715l-directory-index-html-2.1.0.tgz
unpacking source archive /nix/store/18n6vciswf1snlfvv20zwcdv0z5925hz-discovery-channel-5.5.1.tgz
unpacking source archive /nix/store/c87mxz88kja781hbmb4ap2fkzmmdhh3f-debug-2.6.9.tgz
unpacking source archive /nix/store/j0bd0bp0r25dlyrlbbi81m702vczzbd4-ms-2.0.0.tgz
unpacking source archive /nix/store/wm71kdas3zajakw8zkfzf51fbr6vas3g-thunky-0.1.0.tgz
unpacking source archive /nix/store/xfr64adkl8qpb0h3w8adbwk1nnhksh6l-discovery-swarm-5.1.4.tgz
unpacking source archive /nix/store/vcds8q53g739xs6zh3qb455n7kbvwkqk-utp-native-1.7.3.tgz
unpacking source archive /nix/store/wsmhfpqhwvzg7axx08l2038cck2gnxh8-dns-discovery-6.2.3.tgz
unpacking source archive /nix/store/c87mxz88kja781hbmb4ap2fkzmmdhh3f-debug-2.6.9.tgz
unpacking source archive /nix/store/m7r5jpdinyrsz6bmq1llrswnzq8ks05j-lru-2.0.1.tgz
unpacking source archive /nix/store/j0bd0bp0r25dlyrlbbi81m702vczzbd4-ms-2.0.0.tgz
unpacking source archive /nix/store/571z9ralpn1fc15hz0nibm7xcyixwk18-dns-packet-4.2.0.tgz
unpacking source archive /nix/store/68ijy5mrk6dvn8wy65r91g55pqwhnhh0-dns-socket-3.0.0.tgz
unpacking source archive /nix/store/rlw02zgqcwh7rzqgqkj3sxhq9xshczc2-dom-walk-0.1.1.tgz
unpacking source archive /nix/store/6lncns7dzgrycf4p3kcrfdq875nrjn6k-dot-prop-4.2.0.tgz
unpacking source archive /nix/store/g4q9cq6507662fq46cribksqzzjw4p76-duplexer3-0.1.4.tgz
unpacking source archive /nix/store/qmz674z5ddm9clvywy57pykla9m2h8g7-duplexify-3.7.1.tgz
unpacking source archive /nix/store/d8f5j3k561b59l9qpqm4dmcmza05sif2-ecc-jsbn-0.1.2.tgz
unpacking source archive /nix/store/ksfdj542fcgpghrc26idiha2dm45qc0b-end-of-stream-1.4.4.tgz
unpacking source archive /nix/store/xfirwlc3qbp3437fsdlqy7j1nyjg68ab-escape-string-regexp-1.0.5.tgz
unpacking source archive /nix/store/c72lfq6qb0md03ib0y57rarvchj3vq5b-execa-0.7.0.tgz
unpacking source archive /nix/store/a99wl0w41fhbj2y4sbppkl1020r6hfj2-expand-brackets-2.1.4.tgz
unpacking source archive /nix/store/c87mxz88kja781hbmb4ap2fkzmmdhh3f-debug-2.6.9.tgz
unpacking source archive /nix/store/f13s5dfl0dpnw199f73sp92snhd0m4y2-define-property-0.2.5.tgz
unpacking source archive /nix/store/aj629667z1iplzia8a21srcqcl2ngw57-extend-shallow-2.0.1.tgz
unpacking source archive /nix/store/0y1k2ijz2zl37wyf59l2nbiid48yizcz-is-accessor-descriptor-0.1.6.tgz
unpacking source archive /nix/store/qzyzkhzi41h719dgsf2pyd6f6abzxrii-kind-of-3.2.2.tgz
unpacking source archive /nix/store/q3knxv2zzbflx23jvh2iwjkbai5769x5-is-data-descriptor-0.1.4.tgz
unpacking source archive /nix/store/qzyzkhzi41h719dgsf2pyd6f6abzxrii-kind-of-3.2.2.tgz
unpacking source archive /nix/store/dgdm8q03x6rpsmyd166yjdfrvrq09q4h-is-descriptor-0.1.6.tgz
unpacking source archive /nix/store/yp6ciididizmrslxjpg2w8f5ngnyx81s-kind-of-5.1.0.tgz
unpacking source archive /nix/store/j0bd0bp0r25dlyrlbbi81m702vczzbd4-ms-2.0.0.tgz
unpacking source archive /nix/store/kjacn03x2c1hvcds5szzbjcqzyq8x95g-extend-3.0.2.tgz
unpacking source archive /nix/store/4dhvdx287pbv4bpmz3m9va9adi8pfvbg-extend-shallow-3.0.2.tgz
unpacking source archive /nix/store/1fp3iyl6sh0ychqcm286awj4pyrh7vmn-is-extendable-1.0.1.tgz
unpacking source archive /nix/store/5maqd5hv8dzrpvvmvkwk7dgmznhqlqmw-extglob-2.0.4.tgz
unpacking source archive /nix/store/snx7isj4kkqbkcayhnagmwfrl6ds4ywj-define-property-1.0.0.tgz
unpacking source archive /nix/store/aj629667z1iplzia8a21srcqcl2ngw57-extend-shallow-2.0.1.tgz
unpacking source archive /nix/store/wnk95xfhag0wa1gl05qdcsc7hpay4f6f-extsprintf-1.3.0.tgz
unpacking source archive /nix/store/7s62k7nvc9q8dq3fcy5yk5m6hhkwjl8q-eyes-0.1.8.tgz
unpacking source archive /nix/store/s6lprv6mnkzyb4s67b67gzj8qlqxn9qs-fast-bitfield-1.2.2.tgz
unpacking source archive /nix/store/029jn5gb9x0fpcb3qmm87prcn6lri0rm-fast-deep-equal-2.0.1.tgz
unpacking source archive /nix/store/jgidxwahv01x3xzjgdzbv98nfmp4nj3w-fast-json-stable-stringify-2.1.0.tgz
unpacking source archive /nix/store/0jkvbzxdh295vmcayshc5p017lav58fk-fd-lock-1.0.2.tgz
unpacking source archive /nix/store/63p0v5nbx8zrnfcmpl0h6428r4g8r4r2-napi-macros-1.8.2.tgz
unpacking source archive /nix/store/wm97mzncyjgcyfxf3x5qjzjd17wrggcq-fd-read-stream-1.1.0.tgz
unpacking source archive /nix/store/n3y01y2f7zmh0dz80cfzsrmgss7v0h8j-figures-2.0.0.tgz
unpacking source archive /nix/store/7lwsngvswck1p29bmlvah0mmqbknfb8z-fill-range-4.0.0.tgz
unpacking source archive /nix/store/aj629667z1iplzia8a21srcqcl2ngw57-extend-shallow-2.0.1.tgz
unpacking source archive /nix/store/f87r55vxa1zkqr395nycskl3angjq2nh-flat-tree-1.6.0.tgz
unpacking source archive /nix/store/8myh064crxqjns9dgriygncj541gdvjv-for-in-1.0.2.tgz
unpacking source archive /nix/store/nkkq9vs0ghzk9jlcs5k2nac7pbx4nz8j-forever-agent-0.6.1.tgz
unpacking source archive /nix/store/sfq4rallkn18jnll6vb9fm98psa3g7sb-form-data-2.3.3.tgz
unpacking source archive /nix/store/y8jr2walk5s73x4d8jafcl8w8zq5scld-fragment-cache-0.2.1.tgz
unpacking source archive /nix/store/irgck0yn4znl0yf72y902vnfvm46maa6-from2-2.3.0.tgz
unpacking source archive /nix/store/ba8x7lli4r1aby1925daq01i9i9s8b32-fs.realpath-1.0.0.tgz
unpacking source archive /nix/store/bi5qasbhkyj0xghp27idab1c6qf2svpa-get-stream-3.0.0.tgz
unpacking source archive /nix/store/05k5qmq3r9rzvgx0wfajr1x0nbxv20vc-get-value-2.0.6.tgz
unpacking source archive /nix/store/spzkhhyhpr583qy4w7gy8sjpfffpvklc-getpass-0.1.7.tgz
unpacking source archive /nix/store/c0agaclhjn92f8ca7830qs04idk0gnym-glob-7.1.6.tgz
unpacking source archive /nix/store/h5kvik5zw64h013sdh7pbymr3sdg4z85-global-4.3.2.tgz
unpacking source archive /nix/store/kjh4x7h4d3nk3ma83dyrh00y5h7srjvh-global-dirs-0.1.1.tgz
unpacking source archive /nix/store/c1yb5yz70jxnwgwd2lx9pp4yk3r722qg-got-6.7.1.tgz
unpacking source archive /nix/store/b9986rg6s9bxbrjzrv70agvnvwwf7p7l-graceful-fs-4.2.3.tgz
unpacking source archive /nix/store/kjqkhwv9w3262i8idr3pns97pw5mjnay-har-schema-2.0.0.tgz
unpacking source archive /nix/store/0lgdlzmsp9dli46j7g1i8jpd8q8qispv-har-validator-5.1.3.tgz
unpacking source archive /nix/store/yl7c2kh37v2c7vw8hmiiglgjh5pg770d-has-flag-3.0.0.tgz
unpacking source archive /nix/store/d060ryyx2f2hlc36vhigm9slykjfg9ln-has-value-1.0.0.tgz
unpacking source archive /nix/store/4jjnl7na69c2l14159g6lspbczywx30y-has-values-1.0.0.tgz
unpacking source archive /nix/store/znz0c1ra8brxgj30gp7ah68s75a3a203-kind-of-4.0.0.tgz
unpacking source archive /nix/store/n9jhjygi4ymq4dh3y97ky79ky58vh2j5-http-methods-0.1.0.tgz
unpacking source archive /nix/store/g6sysxxy5gzl5z3l35g1747mn21b1lvp-http-signature-1.2.0.tgz
unpacking source archive /nix/store/wb0b5hq8qql9y2iyhsb8x0z86v6xraf4-hypercore-7.7.1.tgz
unpacking source archive /nix/store/ams03ka11acgpmx84d81a1kcj6srvvvz-codecs-2.0.0.tgz
unpacking source archive /nix/store/xs8z6m31l8373vjm5hgbrsgjjwf92jlp-unordered-set-2.0.1.tgz
unpacking source archive /nix/store/61x72lxn19nr5yiybi8ik08cz35cm6yc-hypercore-crypto-1.0.0.tgz
unpacking source archive /nix/store/p46b9c2zavspccrj6zc7j3z9fafmsy4d-hypercore-protocol-6.12.0.tgz
unpacking source archive /nix/store/g0phad04967k2n7zj1wn13xs45n34aj8-varint-5.0.0.tgz
unpacking source archive /nix/store/rl6j0s1slxcqb2dcap8l7mwqs6va1a92-hyperdrive-9.16.0.tgz
unpacking source archive /nix/store/xl53i9qn105xdacssgxllmdnm69f9p7x-hyperdrive-http-4.4.0.tgz
unpacking source archive /nix/store/vlj35n7apln1a96127hbwqbn80scgrjc-hyperdrive-network-speed-2.1.0.tgz
unpacking source archive /nix/store/v74gjb9fai7viwz81hx8dwbdlf0hh5m1-debug-3.2.6.tgz
unpacking source archive /nix/store/k1nvhcp06ris51h7c4vwnx4ff66s6y57-i-0.3.6.tgz
unpacking source archive /nix/store/jbg311ry96cqa12ghf81n0x10yxdik35-import-lazy-2.1.0.tgz
unpacking source archive /nix/store/19nrnfqfp0k560x1aikkf0aifkwvyi9b-imurmurhash-0.1.4.tgz
unpacking source archive /nix/store/m5b3lxagv9x67kwz3mp0bfjpxi27ww57-inflight-1.0.6.tgz
unpacking source archive /nix/store/azvzr4mg5gc3av5b7jr3wzs20ldjrkxz-inherits-2.0.4.tgz
unpacking source archive /nix/store/agdhw2lh7m7qinij52b6fzrvhizxjdwd-ini-1.3.5.tgz
unpacking source archive /nix/store/1pi5a7mf3ig7hhrfl96zk7iz4q01yk3p-inspect-custom-symbol-1.1.1.tgz
unpacking source archive /nix/store/hms24dbayfk63plcvyfwlpd4zgyigx0p-ip-1.1.5.tgz
unpacking source archive /nix/store/g2hdvmmj0ffpm8i9bis53hdybwp4g5vg-is-accessor-descriptor-1.0.0.tgz
unpacking source archive /nix/store/011f5148hdsm6yznj4rl30j4jhzlhrb6-is-buffer-1.1.6.tgz
unpacking source archive /nix/store/hxa8njbvbfikhqi27hrwsd8pyl6qj465-is-ci-1.2.1.tgz
unpacking source archive /nix/store/kis6mxim2cmqrksi1x6v8g1dwzv487a1-is-data-descriptor-1.0.0.tgz
unpacking source archive /nix/store/pcgck1nxqmbh44z2wnynhmvdm1x5sw04-is-descriptor-1.0.2.tgz
unpacking source archive /nix/store/d40566q1li9wdd2jskwhkn4l9yfraqs7-is-extendable-0.1.1.tgz
unpacking source archive /nix/store/jbjmrrggvy3nwj8b7f4fznjw02zr0a03-is-fullwidth-code-point-2.0.0.tgz
unpacking source archive /nix/store/h9r227pgg5ba161pxylpq26rh9lgnj6k-is-function-1.0.1.tgz
unpacking source archive /nix/store/pa478glqnhn040q4a00qbha1d2in3zk2-is-installed-globally-0.1.0.tgz
unpacking source archive /nix/store/h4vj875s0c2dima9jq5dj4ni1y5xbnwm-is-npm-1.0.0.tgz
unpacking source archive /nix/store/x6jjyr3x5x6wsarqcdbrfwsnpjb0p74b-is-number-3.0.0.tgz
unpacking source archive /nix/store/qzyzkhzi41h719dgsf2pyd6f6abzxrii-kind-of-3.2.2.tgz
unpacking source archive /nix/store/1rn9y0sm1y803jbra4jzwgvdih8vzpcb-is-obj-1.0.1.tgz
unpacking source archive /nix/store/ypi7v9zp5g1wzrmcqi2nxdaw7x5957ii-is-options-1.0.1.tgz
unpacking source archive /nix/store/whx2i6zvf8j1z76ycv7b74cg00cqz2bp-is-path-inside-1.0.1.tgz
unpacking source archive /nix/store/mym3xfamsi2xhps48zaxa22wp8rz16zz-is-plain-object-2.0.4.tgz
unpacking source archive /nix/store/i0c2vlglnqa2968w09z848iagvc2cibv-is-redirect-1.0.0.tgz
unpacking source archive /nix/store/6i2hi2syjra752bfhdi23gb4d4yy9lxi-is-retry-allowed-1.2.0.tgz
unpacking source archive /nix/store/4n7kn97mp9zhgwb5w2dwx5nbnz8lxahq-is-stream-1.1.0.tgz
unpacking source archive /nix/store/fz3lim6w2lxcgxqq8c5b8q4hzp5xlaq2-is-string-1.0.4.tgz
unpacking source archive /nix/store/2q3bvx58jcpr1ksmmf1wj88wla39wa48-is-typedarray-1.0.0.tgz
unpacking source archive /nix/store/gaf6dhdrfkwjp826bjskv5i9xd3rbrpy-is-windows-1.0.2.tgz
unpacking source archive /nix/store/mxcs504nxhjx3hyjb63z0cfswh85r5k9-isarray-1.0.0.tgz
unpacking source archive /nix/store/430bf0maxy0480dnzh78f1lf0kq4cbdg-isexe-2.0.0.tgz
unpacking source archive /nix/store/gnygqhc0hciz75mzm87z04va98fkk38l-isobject-3.0.1.tgz
unpacking source archive /nix/store/adl3mb4i8415wpf7fzhgkiswi84hf92k-isstream-0.1.2.tgz
unpacking source archive /nix/store/advzdzz5xhhfyg0xbgdfi4s8c8lp1j4p-iterators-0.1.0.tgz
unpacking source archive /nix/store/djk0njynha44jbg9wy4jk5lkjj61g3gb-jsbn-0.1.1.tgz
unpacking source archive /nix/store/4pa80kjjkwd41ya0j20r2hhdm9zchmx2-json-schema-0.2.3.tgz
unpacking source archive /nix/store/qygc146r018a0dg6pq3y854fq75p7czq-json-schema-traverse-0.4.1.tgz
unpacking source archive /nix/store/zmlhkym8qc63w98csia5mfp1nyirqgy0-json-stringify-safe-5.0.1.tgz
unpacking source archive /nix/store/jrvhviygv1is89b7icqpsbbdf906acp3-jsprim-1.4.1.tgz
unpacking source archive /nix/store/ns3hhm0vxza4wxmcl37rj7pvimx0pxrr-k-bucket-3.3.1.tgz
unpacking source archive /nix/store/1335m24nb81094grk8gwwd0d7q2nb3bd-k-rpc-4.3.1.tgz
unpacking source archive /nix/store/hj6iqnqkm4y3g1za34skyngxzfjsqhk5-k-bucket-4.0.1.tgz
unpacking source archive /nix/store/3gf36sg9i1s9m6l26y2wy4mqf9f9fqwk-k-rpc-socket-1.11.1.tgz
unpacking source archive /nix/store/j8ln4wvnw8bg24b49ix8zvnh9mrsj45a-bencode-2.0.1.tgz
unpacking source archive /nix/store/xpwpq65b9manf1n6qcghfl45jywx1jz1-keypress-0.2.1.tgz
unpacking source archive /nix/store/7zswnzn0g13zk3b7njfpy4kwq3x6a5zs-kind-of-6.0.2.tgz
unpacking source archive /nix/store/bcb242zkgcck1h11c7mpmdrdmr34l1yv-last-one-wins-1.0.4.tgz
unpacking source archive /nix/store/qh47biy6r3knwfq3yd3g8a8hnqh4ryl1-latest-version-3.1.0.tgz
unpacking source archive /nix/store/jg64xk5lkm408mk6fq6my76ca5f4jhp3-length-prefixed-message-3.0.4.tgz
unpacking source archive /nix/store/7p943awl2pflqgpk0w37py82y1kcc1xp-lodash.throttle-4.1.1.tgz
unpacking source archive /nix/store/50r17c9b9n3lrqzlpvvrk25bdzmip4xd-lowercase-keys-1.0.1.tgz
unpacking source archive /nix/store/svs3952n59707z06mj0zn3nf52jp3wd9-lru-3.1.0.tgz
unpacking source archive /nix/store/nijbxr462rdsq4zmi4ca6m9q3rifz7f9-lru-cache-4.1.5.tgz
unpacking source archive /nix/store/s7xh1q7ix49yp9p9q8pjx3753phs4qlr-make-dir-1.3.0.tgz
unpacking source archive /nix/store/zqqyjq9jpxhwx003kim6l9dp7mz8krjg-map-cache-0.2.2.tgz
unpacking source archive /nix/store/cb1wsdkxjwbr76kyppihafxkgpf54bfd-map-visit-1.0.0.tgz
unpacking source archive /nix/store/ikfjmn9f0c1ilnc8fhcshl3x492mmq3c-memory-pager-1.5.0.tgz
unpacking source archive /nix/store/piniwl889ws1qcw2p84gcy6r3pswddbd-menu-string-1.3.0.tgz
unpacking source archive /nix/store/v1asn7kf0r025iarcbkisdwjwwl46jvw-merkle-tree-stream-3.0.3.tgz
unpacking source archive /nix/store/c9qmmzzi13nhj0zbn00v1kbnngyshk3g-micromatch-3.1.10.tgz
unpacking source archive /nix/store/9ggr9jy8xf5df7k94qvccbmjzhmiag35-mime-2.4.4.tgz
unpacking source archive /nix/store/vvgwa5cc5fan2fqy00wi1l7jg100zwxb-mime-db-1.42.0.tgz
unpacking source archive /nix/store/j1qpbc3fvsm4ba2qjnp6ga0xx7hgl45v-mime-types-2.1.25.tgz
unpacking source archive /nix/store/kwwha7360ab7c5c1180y0r2h8k2r9kjg-mimic-response-2.0.0.tgz
unpacking source archive /nix/store/8rpw72fkqccqkrkwk0cax167bhn9rnd1-min-document-2.19.0.tgz
unpacking source archive /nix/store/9xm69v2r4kddrkdv7q8if4c4jyhpra0w-minimatch-3.0.4.tgz
unpacking source archive /nix/store/806ihpwlngawi49k4k4v6mfvj5inxadc-minimist-1.2.0.tgz
unpacking source archive /nix/store/8frrjqzp40ifnazpzq505hi3fw5gckkh-mirror-folder-3.0.0.tgz
unpacking source archive /nix/store/myw6ykgxfnhvl8kdcjhh9yzhcldnn0pz-mixin-deep-1.3.2.tgz
unpacking source archive /nix/store/1fp3iyl6sh0ychqcm286awj4pyrh7vmn-is-extendable-1.0.1.tgz
unpacking source archive /nix/store/m37f4lw83xjss0r2vah1krpcr9g6bg7v-mkdirp-0.5.1.tgz
unpacking source archive /nix/store/8vk41mi7rx832h8yxla8mh6zpxhjfavz-minimist-0.0.8.tgz
unpacking source archive /nix/store/lc4rclv3327mnkvm33f3zbkqqc0jl9rc-ms-2.1.2.tgz
unpacking source archive /nix/store/qxk85lwi58z1vdlp11kg9c0063z5i0k6-multi-random-access-2.1.1.tgz
unpacking source archive /nix/store/yxhi054qks9sb63i1baavlvsckxj82p4-multicast-dns-7.2.0.tgz
unpacking source archive /nix/store/khqvfkh3plqbdfcb3ql6qxs7gp4jyzg2-multistream-2.1.1.tgz
unpacking source archive /nix/store/zx894hs6zsji6imh4xvmmryn8b46s44f-mute-stream-0.0.8.tgz
unpacking source archive /nix/store/snzm4agrfhryp1n2v7j0h7gyvnlh6i2y-mutexify-1.2.0.tgz
unpacking source archive /nix/store/r7mavpgx2sr21q2cqsg3178x9gxgnc29-nan-2.14.0.tgz
unpacking source archive /nix/store/mdpwly7scb5ksnj4cq942yqdmwd4qzsa-nanoassert-1.1.0.tgz
unpacking source archive /nix/store/5f57ja2b1ybd0f9agrg96fgsb9znkm85-nanobus-4.4.0.tgz
unpacking source archive /nix/store/cncxijyxp3vkfbcfz8d5f72b39pmvb2x-nanoguard-1.2.2.tgz
unpacking source archive /nix/store/zy9iwshs509235lh5v51384vgm1n7rxj-nanomatch-1.2.13.tgz
unpacking source archive /nix/store/sa446qaal6yz475i8gavlz9hisf0hps8-nanoscheduler-1.0.3.tgz
unpacking source archive /nix/store/jk9l2j4aswzdnlla9wgj2b8y2vr30adj-nanotiming-7.3.1.tgz
unpacking source archive /nix/store/f966ihkf01ixcrny1qz4wxbwf83q8ssp-napi-macros-2.0.0.tgz
unpacking source archive /nix/store/ippxl6gfik0grl5x0hkd09r78xyzwfsk-ncp-1.0.1.tgz
unpacking source archive /nix/store/nydhrn6syha1bksj1cy6pd1nxbvldhi1-neat-input-1.10.0.tgz
unpacking source archive /nix/store/bbpjz4impwkcj13wl1girwgjfqmnvngk-neat-log-3.1.0.tgz
unpacking source archive /nix/store/6384cc737v1x3kkx7d21p8pb56nvx0dx-neat-spinner-1.0.0.tgz
unpacking source archive /nix/store/96c5pjdnnm1vmhxs1lavz9p8wjmb89s3-neat-tasks-1.1.1.tgz
unpacking source archive /nix/store/fj8yxznyx8lb0a5jdja7k9fq0ghykn1n-nets-3.2.0.tgz
unpacking source archive /nix/store/k8az3sm3bvjz79axydwf5mnpcarvc6nh-network-address-1.1.2.tgz
unpacking source archive /nix/store/g5wm1gbxv3fp4k2hp9kcw3v2pyij260w-node-gyp-build-3.9.0.tgz
unpacking source archive /nix/store/jkn6s65x2pr4hzvrcghlnl4szkpr83s7-normalize-path-2.1.1.tgz
unpacking source archive /nix/store/102km0mk77d88q964aqcy1qchyjjdpw6-npm-run-path-2.0.2.tgz
unpacking source archive /nix/store/q5sa43383532yxjf24jshvp92nxlcgyl-oauth-sign-0.9.0.tgz
unpacking source archive /nix/store/knsvqhmffpdj649z2fmq5bqx5lf4hfph-object-copy-0.1.0.tgz
unpacking source archive /nix/store/f13s5dfl0dpnw199f73sp92snhd0m4y2-define-property-0.2.5.tgz
unpacking source archive /nix/store/0y1k2ijz2zl37wyf59l2nbiid48yizcz-is-accessor-descriptor-0.1.6.tgz
unpacking source archive /nix/store/q3knxv2zzbflx23jvh2iwjkbai5769x5-is-data-descriptor-0.1.4.tgz
unpacking source archive /nix/store/dgdm8q03x6rpsmyd166yjdfrvrq09q4h-is-descriptor-0.1.6.tgz
unpacking source archive /nix/store/yp6ciididizmrslxjpg2w8f5ngnyx81s-kind-of-5.1.0.tgz
unpacking source archive /nix/store/qzyzkhzi41h719dgsf2pyd6f6abzxrii-kind-of-3.2.2.tgz
unpacking source archive /nix/store/cpx5pp70qx8609hlqzwynlfxj57zcgg0-object-visit-1.0.1.tgz
unpacking source archive /nix/store/a7z3xhbxyjdgn0r2xmwz33pkcp9ryg87-object.pick-1.3.0.tgz
unpacking source archive /nix/store/99vx2fb0np7kj6kk2srccv8lh5fgqsx6-once-1.4.0.tgz
unpacking source archive /nix/store/f1fn2m42ggp614ancs42s9x7llsxvfw5-os-homedir-1.0.2.tgz
unpacking source archive /nix/store/nyhy65vd3s3vk4nmifhqxclaa70r9n2n-p-finally-1.0.0.tgz
unpacking source archive /nix/store/fz28d7vgk43s90izzj0pws9gbq98ysy5-package-json-4.0.1.tgz
unpacking source archive /nix/store/s1113xm9w8sc2423ia3q2x3c4w5vzcbh-parse-headers-2.0.3.tgz
unpacking source archive /nix/store/svgymh1s98m17cjd2chbwva0lq5nj4r1-pascalcase-0.1.1.tgz
unpacking source archive /nix/store/c9w6bjbsqfvchm7l6xbs30lhak7pp1jh-path-is-absolute-1.0.1.tgz
unpacking source archive /nix/store/a6pg7wzhyryggn3mpz50lvj79w92ig7p-path-is-inside-1.0.2.tgz
unpacking source archive /nix/store/iwwx4gzwczj87mkfc437ypdp6bk7289v-path-key-2.0.1.tgz
unpacking source archive /nix/store/9x49bgly8qi39gvm56lf9ngisjpvzl2l-performance-now-2.1.0.tgz
unpacking source archive /nix/store/xxd5qc3vlzb2ajgd2543i0ffg583xr6v-pify-3.0.0.tgz
unpacking source archive /nix/store/2mb63nxr91lfwvs1ahdh9njkb8vhdm8f-pkginfo-0.4.1.tgz
unpacking source archive /nix/store/946smwrr7fhav7pa1d0jykchlmjmka29-posix-character-classes-0.1.1.tgz
unpacking source archive /nix/store/f4rasdqp2n7lnq6nl3gsnp4q1w8fjgvb-prepend-http-1.0.4.tgz
unpacking source archive /nix/store/pg2324j4izkjx4cxawi87xz0aml05qx2-prettier-bytes-1.0.4.tgz
unpacking source archive /nix/store/vj8w145v2w6y5qndd345xh26jsiisakx-pretty-hash-1.0.1.tgz
unpacking source archive /nix/store/b4wcvnrixxz6nrfwv7al4hc5xkxrgrfv-process-0.5.2.tgz
unpacking source archive /nix/store/cqb735d0x1imja100fk540rjdks3gva1-process-nextick-args-2.0.1.tgz
unpacking source archive /nix/store/ni756xlsyf673ra2kvf7pi181y1ccb50-progress-string-1.2.2.tgz
unpacking source archive /nix/store/zb5h41llczhmhsk7aw89kcgxkzrjgkw8-prompt-1.0.0.tgz
unpacking source archive /nix/store/825shjjdxfx1mbpw5nsb0ki3ivb6df2m-protocol-buffers-encodings-1.1.0.tgz
unpacking source archive /nix/store/g0phad04967k2n7zj1wn13xs45n34aj8-varint-5.0.0.tgz
unpacking source archive /nix/store/farq10jzx942n2mw19jccg7jrqr69a90-pseudomap-1.0.2.tgz
unpacking source archive /nix/store/7l2wsjf3d11qcav1565pq46vcj9nm4ax-psl-1.6.0.tgz
unpacking source archive /nix/store/hndnjzv46c44irlafhz6k3i4ldh176cf-pump-3.0.0.tgz
unpacking source archive /nix/store/z2miz6wmxdh97qw3z88d352rg11lzgf7-punycode-2.1.1.tgz
unpacking source archive /nix/store/qwhb24khl7r5qd21qc0wgcvmd0k2b27k-qs-6.5.2.tgz
unpacking source archive /nix/store/c8mbambz8p6wzfn23pvcb3s3807b1qs6-random-access-file-2.1.3.tgz
unpacking source archive /nix/store/c08rbkk4mid6i4z00jm914mcyhad2bqq-random-access-memory-3.1.1.tgz
unpacking source archive /nix/store/hs51n8wdp29dddsqiz4c8xxl75pbb777-random-access-storage-1.4.0.tgz
unpacking source archive /nix/store/cfyh2lan3bb004988gdqnmscqv4s5yrv-randombytes-2.1.0.tgz
unpacking source archive /nix/store/s6dpcifbplm7sj5ig8v96mccr5kgxacj-range-parser-1.2.1.tgz
unpacking source archive /nix/store/z0dpj3cdfbxwmpl4y32n680ygn8kihqz-rc-1.2.8.tgz
unpacking source archive /nix/store/qgm78bp546f7pryg1flrapd11axapn7w-read-1.0.7.tgz
unpacking source archive /nix/store/h97syl269gsgns63z38kxs4wb5za8ws3-readable-stream-2.3.6.tgz
unpacking source archive /nix/store/aazscwmbmx7n91nx2rr118iq4a0a6h9v-safe-buffer-5.1.2.tgz
unpacking source archive /nix/store/x8629ga743wnqhnac356q6pwkd548qar-recursive-watch-1.1.4.tgz
unpacking source archive /nix/store/d9qygkxk0kfm04zvmg11nqzrp901z870-regex-not-1.0.2.tgz
unpacking source archive /nix/store/azv1qh43cshy2v95prayqivfab4fldgp-registry-auth-token-3.4.0.tgz
unpacking source archive /nix/store/crs91dw4k58vscvkpl70affn58gybggp-registry-url-3.1.0.tgz
unpacking source archive /nix/store/vs0jrksmsbzbnqw8iil1llqh1sfrf4sx-remove-array-items-1.1.1.tgz
unpacking source archive /nix/store/l36vq748inxdn9c7wz4mfs9h466698i8-remove-trailing-separator-1.1.0.tgz
unpacking source archive /nix/store/r445saim4b7ab9nvv5wr58xr26pkrzvm-repeat-element-1.1.3.tgz
unpacking source archive /nix/store/8v3vb9cisk7jpxirjj7g3yl9b9r7br9s-repeat-string-1.6.1.tgz
unpacking source archive /nix/store/rmfzfs81ykqmj7l8w8857cygllv1bgap-request-2.88.0.tgz
unpacking source archive /nix/store/5s4y9wawgckbj62rzxlifr15ly3jf8qh-resolve-url-0.2.1.tgz
unpacking source archive /nix/store/vl7c4dx9dbwmagjp332ybylls292kd44-ret-0.1.15.tgz
unpacking source archive /nix/store/mfaakxwjpl42472h7p9vvafm3nid6m99-revalidator-0.1.8.tgz
unpacking source archive /nix/store/49kqql1h5njvh7cmlsyrnrl6ljqnjy1q-rimraf-2.7.1.tgz
unpacking source archive /nix/store/ayxlyk7jf53masjr87bw8pymfz358qdr-run-series-1.1.8.tgz
unpacking source archive /nix/store/528x99gc947pl56y4lgmm4a9d4m8mhm4-rusha-0.8.13.tgz
unpacking source archive /nix/store/m597499nqdp0mdnj3mr83c99p2l6wm0l-safe-buffer-5.2.0.tgz
unpacking source archive /nix/store/w2cyj8h3fbaahjnsic4i5s4m1m3cx5bb-safe-regex-1.1.0.tgz
unpacking source archive /nix/store/p2a55pi17q2i9dnwlcbfc9mk0iwmw9dl-safer-buffer-2.1.2.tgz
unpacking source archive /nix/store/gll14kwxsz9ggfhngafafh64rv4a02fr-semver-5.7.1.tgz
unpacking source archive /nix/store/k4my4lczsa9i0ay5a3252pqsb92g3cnx-semver-diff-2.1.0.tgz
unpacking source archive /nix/store/hj7p7yvnn1663sl52lcahcr7nl1m8d7y-set-value-2.0.1.tgz
unpacking source archive /nix/store/aj629667z1iplzia8a21srcqcl2ngw57-extend-shallow-2.0.1.tgz
unpacking source archive /nix/store/jkmzw6xwl4pqadq5sb8r895vsb3k11q5-shebang-command-1.2.0.tgz
unpacking source archive /nix/store/c4w4vf1afbah7dhfalc28i1diihp2s9w-shebang-regex-1.0.0.tgz
unpacking source archive /nix/store/2pc30dnwx91sjhhv947b4vmxi1hnvq8n-signal-exit-3.0.2.tgz
unpacking source archive /nix/store/w87fsn2xg3jrb2dvs0rfa31c0i743c69-signed-varint-2.0.1.tgz
unpacking source archive /nix/store/g0phad04967k2n7zj1wn13xs45n34aj8-varint-5.0.0.tgz
unpacking source archive /nix/store/phsi152rnh2z4xxvyxcqsdswngmvcdnn-simple-concat-1.0.0.tgz
unpacking source archive /nix/store/bcvwjwg1zbngvjv57nkppv5kkjh4xfvl-simple-get-3.1.0.tgz
unpacking source archive /nix/store/zsb1346ibkk5vfcvkajfc8yzrg5wcnsv-simple-sha1-2.1.2.tgz
unpacking source archive /nix/store/i6r8p0fy4a9z5r3w04a4pvyh8iziacl3-siphash24-1.1.1.tgz
unpacking source archive /nix/store/l00dhyvywymcy3345znvkfm4lvw4z0q2-slice-ansi-1.0.0.tgz
unpacking source archive /nix/store/hljswnl6z9ix9ly5x546d6qjia9wpp60-snapdragon-0.8.2.tgz
unpacking source archive /nix/store/c87mxz88kja781hbmb4ap2fkzmmdhh3f-debug-2.6.9.tgz
unpacking source archive /nix/store/f13s5dfl0dpnw199f73sp92snhd0m4y2-define-property-0.2.5.tgz
unpacking source archive /nix/store/aj629667z1iplzia8a21srcqcl2ngw57-extend-shallow-2.0.1.tgz
unpacking source archive /nix/store/0y1k2ijz2zl37wyf59l2nbiid48yizcz-is-accessor-descriptor-0.1.6.tgz
unpacking source archive /nix/store/qzyzkhzi41h719dgsf2pyd6f6abzxrii-kind-of-3.2.2.tgz
unpacking source archive /nix/store/q3knxv2zzbflx23jvh2iwjkbai5769x5-is-data-descriptor-0.1.4.tgz
unpacking source archive /nix/store/qzyzkhzi41h719dgsf2pyd6f6abzxrii-kind-of-3.2.2.tgz
unpacking source archive /nix/store/dgdm8q03x6rpsmyd166yjdfrvrq09q4h-is-descriptor-0.1.6.tgz
unpacking source archive /nix/store/yp6ciididizmrslxjpg2w8f5ngnyx81s-kind-of-5.1.0.tgz
unpacking source archive /nix/store/j0bd0bp0r25dlyrlbbi81m702vczzbd4-ms-2.0.0.tgz
unpacking source archive /nix/store/f5z033w9f95lhiy1vapa8a44mjgaj7d8-snapdragon-node-2.1.1.tgz
unpacking source archive /nix/store/snx7isj4kkqbkcayhnagmwfrl6ds4ywj-define-property-1.0.0.tgz
unpacking source archive /nix/store/9f8j0b9b9zvna19w9c2cb51qqy7nln0m-snapdragon-util-3.0.1.tgz
unpacking source archive /nix/store/qzyzkhzi41h719dgsf2pyd6f6abzxrii-kind-of-3.2.2.tgz
unpacking source archive /nix/store/pqj1gvbwr98asqscps4mmrcx3fwv14mw-sodium-javascript-0.5.5.tgz
unpacking source archive /nix/store/dlsdvpyzk2bx31k6wal5b0bbn71l8yjp-sodium-native-2.4.6.tgz
unpacking source archive /nix/store/q066079m577lfz91zl4kk0sfzr72pzfn-node-gyp-build-4.2.0.tgz
unpacking source archive /nix/store/4h1bqbfljkm3a2gfzqq15l6d8xim25hk-sodium-universal-2.0.0.tgz
unpacking source archive /nix/store/ck49ma753r45qadbzi082d75x6iiw1y4-sorted-array-functions-1.2.0.tgz
unpacking source archive /nix/store/5j9g60s1j6mh9m1m09gfmf0v9agcxs2r-sorted-indexof-1.0.0.tgz
unpacking source archive /nix/store/dpacg0ppk26x8vwr7f68naszk7sidhq8-source-map-0.5.7.tgz
unpacking source archive /nix/store/9bd9n0k5ww99m2irbyv9kfrzrcpgng83-source-map-resolve-0.5.2.tgz
unpacking source archive /nix/store/g21ar084fqc710br78cdxj9d4l1vhmqf-source-map-url-0.4.0.tgz
unpacking source archive /nix/store/15cfzqvrbl9z5gn7x5ibvfyf1a957n1s-sparse-bitfield-3.0.3.tgz
unpacking source archive /nix/store/5z03yn3m0zaq30gwqrflmhabk8yp24fy-speedometer-1.1.0.tgz
unpacking source archive /nix/store/a3vihfaa2ryci8p5v5y7dwyqgqghdxfd-split-string-3.1.0.tgz
unpacking source archive /nix/store/38s551sc6kx6j616fi1nnj228hq3i3b2-sshpk-1.16.1.tgz
unpacking source archive /nix/store/2n37yvlkcmvfcmvjj1bmjv0f4xlgg2yz-stack-trace-0.0.10.tgz
unpacking source archive /nix/store/619dk008mxwmnwjp1kdx9rv8cmlp3z7l-static-extend-0.1.2.tgz
unpacking source archive /nix/store/f13s5dfl0dpnw199f73sp92snhd0m4y2-define-property-0.2.5.tgz
unpacking source archive /nix/store/0y1k2ijz2zl37wyf59l2nbiid48yizcz-is-accessor-descriptor-0.1.6.tgz
unpacking source archive /nix/store/qzyzkhzi41h719dgsf2pyd6f6abzxrii-kind-of-3.2.2.tgz
unpacking source archive /nix/store/q3knxv2zzbflx23jvh2iwjkbai5769x5-is-data-descriptor-0.1.4.tgz
unpacking source archive /nix/store/qzyzkhzi41h719dgsf2pyd6f6abzxrii-kind-of-3.2.2.tgz
unpacking source archive /nix/store/dgdm8q03x6rpsmyd166yjdfrvrq09q4h-is-descriptor-0.1.6.tgz
unpacking source archive /nix/store/yp6ciididizmrslxjpg2w8f5ngnyx81s-kind-of-5.1.0.tgz
unpacking source archive /nix/store/i3fbpf26d4chjr986lsdxr749362hggl-stream-collector-1.0.1.tgz
unpacking source archive /nix/store/z2m4yadq46lg96hz9a44wg68whsyjikf-stream-each-1.2.3.tgz
unpacking source archive /nix/store/g7j59rfp2id4bxpr0nqif5i5bh8ngqw9-stream-parser-0.3.1.tgz
unpacking source archive /nix/store/c87mxz88kja781hbmb4ap2fkzmmdhh3f-debug-2.6.9.tgz
unpacking source archive /nix/store/j0bd0bp0r25dlyrlbbi81m702vczzbd4-ms-2.0.0.tgz
unpacking source archive /nix/store/b1bdjma99r297qw1h3d04scq7vz49ahi-stream-shift-1.0.1.tgz
unpacking source archive /nix/store/2scfk50vq38cidvbv6j0kj86i0zxsx5k-string-width-2.1.1.tgz
unpacking source archive /nix/store/hkdfsf6gmzslax6v0izh15aw9s6kw2zm-string_decoder-1.1.1.tgz
unpacking source archive /nix/store/aazscwmbmx7n91nx2rr118iq4a0a6h9v-safe-buffer-5.1.2.tgz
unpacking source archive /nix/store/kbb461ljysngpa4v2w32wvbf2rzy46mg-strip-ansi-4.0.0.tgz
unpacking source archive /nix/store/42b6lbplga1lbz8cn9d51j74w4g2y6b0-strip-eof-1.0.0.tgz
unpacking source archive /nix/store/p3m1kn6hyinns1p9g95mz74q9hbjqk2k-strip-json-comments-2.0.1.tgz
unpacking source archive /nix/store/lyaybwjqmjmyqs1mjq0jiinihff2454m-subcommand-2.1.1.tgz
unpacking source archive /nix/store/rqnp3mxxf03pnvnm7rd7vkz04gqmki3h-supports-color-5.5.0.tgz
unpacking source archive /nix/store/03cj05inkm74lp7s0nxwpkjm77kzpsli-term-size-1.2.0.tgz
unpacking source archive /nix/store/nb1xy1zp9ssji33b7ywrngc5xwgfj5nq-throttle-1.0.3.tgz
unpacking source archive /nix/store/23irz8l1axz7kll20dqb5zcdg48h32nx-thunky-1.1.0.tgz
unpacking source archive /nix/store/y8aq3s1449iwpqfzsmgw6d7frawb9rak-timed-out-4.0.1.tgz
unpacking source archive /nix/store/d7vbs8ddbn8v0kcl28pgq6gyqxkgw5nr-timeout-refresh-1.0.1.tgz
unpacking source archive /nix/store/0a85n9y8w7ivjj584vk82d4778452lig-to-buffer-1.1.1.tgz
unpacking source archive /nix/store/9q51lrizxa0llyy42iwsmgsrk90y8yis-to-object-path-0.3.0.tgz
unpacking source archive /nix/store/qzyzkhzi41h719dgsf2pyd6f6abzxrii-kind-of-3.2.2.tgz
unpacking source archive /nix/store/kr0cwrqxjdjx9zr98mv7q0di7dqnxlby-to-regex-3.0.2.tgz
unpacking source archive /nix/store/f201bdwdhwqnn6q94rcg1nh7ckkhd4ik-to-regex-range-2.1.1.tgz
unpacking source archive /nix/store/pk22fpi57d9p15kkb5nmz9hqxmsfw03b-toiletdb-1.4.1.tgz
unpacking source archive /nix/store/c87mxz88kja781hbmb4ap2fkzmmdhh3f-debug-2.6.9.tgz
unpacking source archive /nix/store/j0bd0bp0r25dlyrlbbi81m702vczzbd4-ms-2.0.0.tgz
unpacking source archive /nix/store/clildawvd8ykm8ni5yqdizfp14nji8vd-tough-cookie-2.4.3.tgz
unpacking source archive /nix/store/w5js7fk0r4kk6zjpq4jas95lxvh76cgr-punycode-1.4.1.tgz
unpacking source archive /nix/store/2cl5pczj46kz54y524r7a4nfvlm6hvf8-township-client-1.3.2.tgz
unpacking source archive /nix/store/x0lii7nby2id84b7x4k6pvlwrgdaxy29-is-number-2.1.0.tgz
unpacking source archive /nix/store/qzyzkhzi41h719dgsf2pyd6f6abzxrii-kind-of-3.2.2.tgz
unpacking source archive /nix/store/cg5xym0a6rsfvxhrg8lqala24gigsnim-ttl-1.3.1.tgz
unpacking source archive /nix/store/s1dyvar6kxm4gdkn6wm4lv8y5vha4yyq-tunnel-agent-0.6.0.tgz
unpacking source archive /nix/store/s3g883kwf6q8f9rm3c7dd0sqs0ldcbg6-tweetnacl-0.14.5.tgz
unpacking source archive /nix/store/pjma93pkqdyjybpgmmyhyz0glpx5sw8y-typedarray-0.0.6.tgz
unpacking source archive /nix/store/rzbjh8fgc2fch457ka8wvkvwqg7p63h8-uint64be-2.0.2.tgz
unpacking source archive /nix/store/yim9jaglwfmy53sadvr7gs11am46mfzn-union-value-1.0.1.tgz
unpacking source archive /nix/store/mzijdpy58da187n27lf8m4lfvniglsrd-unique-string-1.0.0.tgz
unpacking source archive /nix/store/7s1ysysgf4q0n064wgb8k2pw02jsziql-unixify-1.0.0.tgz
unpacking source archive /nix/store/0fj1izpj3cn8cb04d2cphncjlhj85ar1-unordered-array-remove-1.0.2.tgz
unpacking source archive /nix/store/03vy41hinf40195jn5z23kmf8bp4a3g5-unordered-set-1.1.0.tgz
unpacking source archive /nix/store/srqc391azzqdpajsn5fvp2rg55agdllj-unset-value-1.0.0.tgz
unpacking source archive /nix/store/khavka4w753fg44cvhi3w3sa5ymvr4xy-has-value-0.3.1.tgz
unpacking source archive /nix/store/040g38rrj3w0x69b3almv5nn361clfz4-isobject-2.1.0.tgz
unpacking source archive /nix/store/idxplwcqv8j8fzfn20f93xh90d3169ni-has-values-0.1.4.tgz
unpacking source archive /nix/store/b6l1qh8d97ryfadvfgvdk83j4ygfmhpk-untildify-3.0.3.tgz
unpacking source archive /nix/store/h5cknby55g5srfbnw5vabb52c7vsisc4-unzip-response-2.0.1.tgz
unpacking source archive /nix/store/cnxhh63zwf83wlm8hmjvw8cph6r0bj8p-update-notifier-2.5.0.tgz
unpacking source archive /nix/store/q9drqpfb11zad973l2q5h08yc81l4skp-uri-js-4.2.2.tgz
unpacking source archive /nix/store/q49b2g88cml42b3zl7w3q099n9nq7dzv-urix-0.1.0.tgz
unpacking source archive /nix/store/g86vjrib9ypnni2kl3lm1rpgxwr32i5n-url-parse-lax-1.0.0.tgz
unpacking source archive /nix/store/shrjl7kvwg6hhxczbs45lzd4rhzakxy5-use-3.1.1.tgz
unpacking source archive /nix/store/35w0c1f0rw19x6p1b4b9lvbc3x23w8cs-util-deprecate-1.0.2.tgz
unpacking source archive /nix/store/63hfa6y2p5fbrjasjilhgskv08p3sp1w-utile-0.3.0.tgz
unpacking source archive /nix/store/ivv2yx4n9gbd8652dizran63rs5hy1p4-utp-native-2.1.5.tgz
unpacking source archive /nix/store/q066079m577lfz91zl4kk0sfzr72pzfn-node-gyp-build-4.2.0.tgz
unpacking source archive /nix/store/37924w5f638bvzf3kq9mgbxdxw6z9fjh-readable-stream-3.4.0.tgz
unpacking source archive /nix/store/xs8z6m31l8373vjm5hgbrsgjjwf92jlp-unordered-set-2.0.1.tgz
unpacking source archive /nix/store/mkji4gkga8az4bsyfals7clzx68h0zqq-uuid-3.3.3.tgz
unpacking source archive /nix/store/8ssk8wjdakzkjiwyn03vixyf1gjw11dg-varint-3.0.1.tgz
unpacking source archive /nix/store/x7jm3cmy61528gb9m92cpmdwk3s8zag6-verror-1.10.0.tgz
unpacking source archive /nix/store/8cqj54pff0s2jhil3lxy3r0m1is0x800-which-1.3.1.tgz
unpacking source archive /nix/store/jhi3jsbmj7bj8dzf46873w4qqad7x4np-widest-line-2.0.1.tgz
unpacking source archive /nix/store/2n5qkqdr75ifmap43rgvicivymk7n92w-winston-2.1.1.tgz
unpacking source archive /nix/store/f9ri5v1l3dsj6q2w3b1dyy1rbg8v57jd-async-1.0.0.tgz
unpacking source archive /nix/store/qwmb90rw6q9ifi5c93yn4smg1kb9mrsy-colors-1.0.3.tgz
unpacking source archive /nix/store/4w60mxj1jrki2mkky5k15zkwn84v8l3m-pkginfo-0.3.1.tgz
unpacking source archive /nix/store/wa4iwdsy5dsa4fpgkmfb3wbkln886im5-wrappy-1.0.2.tgz
unpacking source archive /nix/store/969zpmw0f54g4jzz1wcwvl7fm49d8lk5-write-file-atomic-2.4.3.tgz
unpacking source archive /nix/store/1pl2m0lmrwmmq50bvkzizlrrmay9i6fy-xdg-basedir-3.0.0.tgz
unpacking source archive /nix/store/3iwa21l3yasirh6230ri2d7n0mfc6rfp-xhr-2.5.0.tgz
unpacking source archive /nix/store/1148xbk4niagy8x832lfv41wf1cvr4xv-xsalsa20-1.1.0.tgz
unpacking source archive /nix/store/j93r3grj36pzbq4bz47qfximx7ffawgy-xtend-4.0.2.tgz
unpacking source archive /nix/store/ikpdr887y96sybx61gy4yag0lyrwky0q-yallist-2.1.2.tgz
pinpointing versions of dependencies...
patching script interpreter paths in .
./dat/download.sh: interpreter directive changed from "/bin/bash" to "/nix/store/b34zjdmq5l8k6rwdykjx55yl9r9isl8k-bash-4.4-p23/bin/bash"
./dat/package.sh: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/b34zjdmq5l8k6rwdykjx55yl9r9isl8k-bash-4.4-p23/bin/sh"
./dat/bin/cli.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/879mgm5i0has8bi67janh0dk1h1bxqnj-nodejs-10.17.0/bin/node"
./dat/node_modules/ajv/scripts/info: interpreter directive changed from "/usr/bin/env node" to "/nix/store/879mgm5i0has8bi67janh0dk1h1bxqnj-nodejs-10.17.0/bin/node"
./dat/node_modules/ajv/scripts/prepare-tests: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/b34zjdmq5l8k6rwdykjx55yl9r9isl8k-bash-4.4-p23/bin/sh"
./dat/node_modules/ajv/scripts/publish-built-version: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/b34zjdmq5l8k6rwdykjx55yl9r9isl8k-bash-4.4-p23/bin/bash"
./dat/node_modules/ajv/scripts/travis-gh-pages: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/b34zjdmq5l8k6rwdykjx55yl9r9isl8k-bash-4.4-p23/bin/bash"
./dat/node_modules/async/support/sync-package-managers.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/879mgm5i0has8bi67janh0dk1h1bxqnj-nodejs-10.17.0/bin/node"
./dat/node_modules/bittorrent-dht/bin/update-authors.sh: interpreter directive changed from "/bin/sh" to "/nix/store/b34zjdmq5l8k6rwdykjx55yl9r9isl8k-bash-4.4-p23/bin/sh"
./dat/node_modules/dat-doctor/cli.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/879mgm5i0has8bi67janh0dk1h1bxqnj-nodejs-10.17.0/bin/node"
./dat/node_modules/dat-log/cli.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/879mgm5i0has8bi67janh0dk1h1bxqnj-nodejs-10.17.0/bin/node"
./dat/node_modules/discovery-swarm/node_modules/utp-native/ucat.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/879mgm5i0has8bi67janh0dk1h1bxqnj-nodejs-10.17.0/bin/node"
./dat/node_modules/dns-discovery/bin.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/879mgm5i0has8bi67janh0dk1h1bxqnj-nodejs-10.17.0/bin/node"
./dat/node_modules/is-ci/bin.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/879mgm5i0has8bi67janh0dk1h1bxqnj-nodejs-10.17.0/bin/node"
./dat/node_modules/mime/cli.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/879mgm5i0has8bi67janh0dk1h1bxqnj-nodejs-10.17.0/bin/node"
./dat/node_modules/mime/src/build.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/879mgm5i0has8bi67janh0dk1h1bxqnj-nodejs-10.17.0/bin/node"
./dat/node_modules/mkdirp/bin/cmd.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/879mgm5i0has8bi67janh0dk1h1bxqnj-nodejs-10.17.0/bin/node"
./dat/node_modules/multicast-dns/cli.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/879mgm5i0has8bi67janh0dk1h1bxqnj-nodejs-10.17.0/bin/node"
./dat/node_modules/nan/tools/1to2.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/879mgm5i0has8bi67janh0dk1h1bxqnj-nodejs-10.17.0/bin/node"
./dat/node_modules/ncp/bin/ncp: interpreter directive changed from "/usr/bin/env node" to "/nix/store/879mgm5i0has8bi67janh0dk1h1bxqnj-nodejs-10.17.0/bin/node"
./dat/node_modules/network-address/cli.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/879mgm5i0has8bi67janh0dk1h1bxqnj-nodejs-10.17.0/bin/node"
./dat/node_modules/node-gyp-build/bin.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/879mgm5i0has8bi67janh0dk1h1bxqnj-nodejs-10.17.0/bin/node"
./dat/node_modules/node-gyp-build/build-test.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/879mgm5i0has8bi67janh0dk1h1bxqnj-nodejs-10.17.0/bin/node"
./dat/node_modules/node-gyp-build/optional.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/879mgm5i0has8bi67janh0dk1h1bxqnj-nodejs-10.17.0/bin/node"
./dat/node_modules/rc/cli.js: interpreter directive changed from " /usr/bin/env node" to "/nix/store/879mgm5i0has8bi67janh0dk1h1bxqnj-nodejs-10.17.0/bin/node"
./dat/node_modules/recursive-watch/bin.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/879mgm5i0has8bi67janh0dk1h1bxqnj-nodejs-10.17.0/bin/node"
./dat/node_modules/rimraf/bin.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/879mgm5i0has8bi67janh0dk1h1bxqnj-nodejs-10.17.0/bin/node"
./dat/node_modules/semver/bin/semver: interpreter directive changed from "/usr/bin/env node" to "/nix/store/879mgm5i0has8bi67janh0dk1h1bxqnj-nodejs-10.17.0/bin/node"
./dat/node_modules/sodium-native/configure: interpreter directive changed from "/bin/sh" to "/nix/store/b34zjdmq5l8k6rwdykjx55yl9r9isl8k-bash-4.4-p23/bin/sh"
./dat/node_modules/sodium-native/libsodium/autogen.sh: interpreter directive changed from " /bin/sh" to "/nix/store/b34zjdmq5l8k6rwdykjx55yl9r9isl8k-bash-4.4-p23/bin/sh"
./dat/node_modules/sodium-native/libsodium/dist-build/android-arm.sh: interpreter directive changed from "/bin/sh" to "/nix/store/b34zjdmq5l8k6rwdykjx55yl9r9isl8k-bash-4.4-p23/bin/sh"
./dat/node_modules/sodium-native/libsodium/dist-build/android-armv7-a.sh: interpreter directive changed from "/bin/sh" to "/nix/store/b34zjdmq5l8k6rwdykjx55yl9r9isl8k-bash-4.4-p23/bin/sh"
./dat/node_modules/sodium-native/libsodium/dist-build/android-armv8-a.sh: interpreter directive changed from "/bin/sh" to "/nix/store/b34zjdmq5l8k6rwdykjx55yl9r9isl8k-bash-4.4-p23/bin/sh"
./dat/node_modules/sodium-native/libsodium/dist-build/android-build.sh: interpreter directive changed from " /bin/sh" to "/nix/store/b34zjdmq5l8k6rwdykjx55yl9r9isl8k-bash-4.4-p23/bin/sh"
./dat/node_modules/sodium-native/libsodium/dist-build/android-mips32.sh: interpreter directive changed from "/bin/sh" to "/nix/store/b34zjdmq5l8k6rwdykjx55yl9r9isl8k-bash-4.4-p23/bin/sh"
./dat/node_modules/sodium-native/libsodium/dist-build/android-mips64.sh: interpreter directive changed from "/bin/sh" to "/nix/store/b34zjdmq5l8k6rwdykjx55yl9r9isl8k-bash-4.4-p23/bin/sh"
./dat/node_modules/sodium-native/libsodium/dist-build/android-x86_64.sh: interpreter directive changed from "/bin/sh" to "/nix/store/b34zjdmq5l8k6rwdykjx55yl9r9isl8k-bash-4.4-p23/bin/sh"
./dat/node_modules/sodium-native/libsodium/dist-build/android-x86.sh: interpreter directive changed from "/bin/sh" to "/nix/store/b34zjdmq5l8k6rwdykjx55yl9r9isl8k-bash-4.4-p23/bin/sh"
./dat/node_modules/sodium-native/libsodium/dist-build/emscripten.sh: interpreter directive changed from " /bin/sh" to "/nix/store/b34zjdmq5l8k6rwdykjx55yl9r9isl8k-bash-4.4-p23/bin/sh"
./dat/node_modules/sodium-native/libsodium/dist-build/generate-emscripten-symbols.sh: interpreter directive changed from " /bin/sh" to "/nix/store/b34zjdmq5l8k6rwdykjx55yl9r9isl8k-bash-4.4-p23/bin/sh"
./dat/node_modules/sodium-native/libsodium/dist-build/ios.sh: interpreter directive changed from " /bin/sh" to "/nix/store/b34zjdmq5l8k6rwdykjx55yl9r9isl8k-bash-4.4-p23/bin/sh"
./dat/node_modules/sodium-native/libsodium/dist-build/msys2-win32.sh: interpreter directive changed from " /bin/sh" to "/nix/store/b34zjdmq5l8k6rwdykjx55yl9r9isl8k-bash-4.4-p23/bin/sh"
./dat/node_modules/sodium-native/libsodium/dist-build/msys2-win64.sh: interpreter directive changed from " /bin/sh" to "/nix/store/b34zjdmq5l8k6rwdykjx55yl9r9isl8k-bash-4.4-p23/bin/sh"
./dat/node_modules/sodium-native/libsodium/dist-build/nativeclient-pnacl.sh: interpreter directive changed from " /bin/sh" to "/nix/store/b34zjdmq5l8k6rwdykjx55yl9r9isl8k-bash-4.4-p23/bin/sh"
./dat/node_modules/sodium-native/libsodium/dist-build/nativeclient-x86_64.sh: interpreter directive changed from " /bin/sh" to "/nix/store/b34zjdmq5l8k6rwdykjx55yl9r9isl8k-bash-4.4-p23/bin/sh"
./dat/node_modules/sodium-native/libsodium/dist-build/nativeclient-x86.sh: interpreter directive changed from " /bin/sh" to "/nix/store/b34zjdmq5l8k6rwdykjx55yl9r9isl8k-bash-4.4-p23/bin/sh"
./dat/node_modules/sodium-native/libsodium/dist-build/osx.sh: interpreter directive changed from " /bin/sh" to "/nix/store/b34zjdmq5l8k6rwdykjx55yl9r9isl8k-bash-4.4-p23/bin/sh"
./dat/node_modules/sodium-native/libsodium/dist-build/watchos.sh: interpreter directive changed from " /bin/sh" to "/nix/store/b34zjdmq5l8k6rwdykjx55yl9r9isl8k-bash-4.4-p23/bin/sh"
./dat/node_modules/sodium-native/libsodium/test/constcheck.sh: interpreter directive changed from " /bin/sh" to "/nix/store/b34zjdmq5l8k6rwdykjx55yl9r9isl8k-bash-4.4-p23/bin/sh"
./dat/node_modules/sodium-native/libsodium/test/default/nacl-test-wrapper.sh: interpreter directive changed from " /bin/sh" to "/nix/store/b34zjdmq5l8k6rwdykjx55yl9r9isl8k-bash-4.4-p23/bin/sh"
./dat/node_modules/sodium-native/node_modules/node-gyp-build/bin.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/879mgm5i0has8bi67janh0dk1h1bxqnj-nodejs-10.17.0/bin/node"
./dat/node_modules/sodium-native/node_modules/node-gyp-build/build-test.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/879mgm5i0has8bi67janh0dk1h1bxqnj-nodejs-10.17.0/bin/node"
./dat/node_modules/sodium-native/node_modules/node-gyp-build/optional.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/879mgm5i0has8bi67janh0dk1h1bxqnj-nodejs-10.17.0/bin/node"
./dat/node_modules/sshpk/bin/sshpk-conv: interpreter directive changed from "/usr/bin/env node" to "/nix/store/879mgm5i0has8bi67janh0dk1h1bxqnj-nodejs-10.17.0/bin/node"
./dat/node_modules/sshpk/bin/sshpk-sign: interpreter directive changed from "/usr/bin/env node" to "/nix/store/879mgm5i0has8bi67janh0dk1h1bxqnj-nodejs-10.17.0/bin/node"
./dat/node_modules/sshpk/bin/sshpk-verify: interpreter directive changed from "/usr/bin/env node" to "/nix/store/879mgm5i0has8bi67janh0dk1h1bxqnj-nodejs-10.17.0/bin/node"
./dat/node_modules/utp-native/ucat.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/879mgm5i0has8bi67janh0dk1h1bxqnj-nodejs-10.17.0/bin/node"
./dat/node_modules/utp-native/node_modules/node-gyp-build/bin.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/879mgm5i0has8bi67janh0dk1h1bxqnj-nodejs-10.17.0/bin/node"
./dat/node_modules/utp-native/node_modules/node-gyp-build/build-test.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/879mgm5i0has8bi67janh0dk1h1bxqnj-nodejs-10.17.0/bin/node"
./dat/node_modules/utp-native/node_modules/node-gyp-build/optional.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/879mgm5i0has8bi67janh0dk1h1bxqnj-nodejs-10.17.0/bin/node"
./dat/node_modules/uuid/bin/uuid: interpreter directive changed from "/usr/bin/env node" to "/nix/store/879mgm5i0has8bi67janh0dk1h1bxqnj-nodejs-10.17.0/bin/node"
./dat/node_modules/which/bin/which: interpreter directive changed from "/usr/bin/env node" to "/nix/store/879mgm5i0has8bi67janh0dk1h1bxqnj-nodejs-10.17.0/bin/node"
./dat/node_modules/winston/node_modules/async/support/sync-package-managers.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/879mgm5i0has8bi67janh0dk1h1bxqnj-nodejs-10.17.0/bin/node"
No package-lock.json file found, reconstructing...
Adding metadata fields to: node_modules/abstract-random-access/package.json
Adding metadata fields to: node_modules/ajv/package.json
Adding metadata fields to: node_modules/ansi-align/package.json
Adding metadata fields to: node_modules/ansi-diff/package.json
Adding metadata fields to: node_modules/ansi-regex/package.json
Adding metadata fields to: node_modules/ansi-split/package.json
Adding metadata fields to: node_modules/ansi-styles/package.json
Adding metadata fields to: node_modules/anymatch/package.json
Adding metadata fields to: node_modules/ap/package.json
Adding metadata fields to: node_modules/append-tree/package.json
Adding metadata fields to: node_modules/append-tree/node_modules/process-nextick-args/package.json
Adding metadata fields to: node_modules/append-tree/node_modules/varint/package.json
Adding metadata fields to: node_modules/arr-diff/package.json
Adding metadata fields to: node_modules/arr-flatten/package.json
Adding metadata fields to: node_modules/arr-union/package.json
Adding metadata fields to: node_modules/array-lru/package.json
Adding metadata fields to: node_modules/array-unique/package.json
Adding metadata fields to: node_modules/asn1/package.json
Adding metadata fields to: node_modules/assert-plus/package.json
Adding metadata fields to: node_modules/assign-symbols/package.json
Adding metadata fields to: node_modules/async/package.json
Adding metadata fields to: node_modules/asynckit/package.json
Adding metadata fields to: node_modules/atob/package.json
Adding metadata fields to: node_modules/atomic-batcher/package.json
Adding metadata fields to: node_modules/aws-sign2/package.json
Adding metadata fields to: node_modules/aws4/package.json
Adding metadata fields to: node_modules/balanced-match/package.json
Adding metadata fields to: node_modules/base/package.json
Adding metadata fields to: node_modules/base/node_modules/define-property/package.json
Adding metadata fields to: node_modules/bcrypt-pbkdf/package.json
Adding metadata fields to: node_modules/bencode/package.json
Adding metadata fields to: node_modules/bitfield-rle/package.json
Adding metadata fields to: node_modules/bitfield-rle/node_modules/varint/package.json
Adding metadata fields to: node_modules/bittorrent-dht/package.json
Adding metadata fields to: node_modules/bittorrent-dht/node_modules/debug/package.json
Adding metadata fields to: node_modules/blake2b/package.json
Adding metadata fields to: node_modules/blake2b-wasm/package.json
Adding metadata fields to: node_modules/body/package.json
Adding metadata fields to: node_modules/boxen/package.json
Adding metadata fields to: node_modules/brace-expansion/package.json
Adding metadata fields to: node_modules/braces/package.json
Adding metadata fields to: node_modules/braces/node_modules/extend-shallow/package.json
Adding metadata fields to: node_modules/buffer-alloc/package.json
Adding metadata fields to: node_modules/buffer-alloc-unsafe/package.json
Adding metadata fields to: node_modules/buffer-equals/package.json
Adding metadata fields to: node_modules/buffer-fill/package.json
Adding metadata fields to: node_modules/buffer-from/package.json
Adding metadata fields to: node_modules/bulk-write-stream/package.json
Adding metadata fields to: node_modules/bytes/package.json
Adding metadata fields to: node_modules/cache-base/package.json
Adding metadata fields to: node_modules/call-me-maybe/package.json
Adding metadata fields to: node_modules/camelcase/package.json
Adding metadata fields to: node_modules/capture-stack-trace/package.json
Adding metadata fields to: node_modules/caseless/package.json
Adding metadata fields to: node_modules/chalk/package.json
Adding metadata fields to: node_modules/chrome-dgram/package.json
Adding metadata fields to: node_modules/chrome-dns/package.json
Adding metadata fields to: node_modules/chrome-net/package.json
Adding metadata fields to: node_modules/ci-info/package.json
Adding metadata fields to: node_modules/circular-append-file/package.json
Adding metadata fields to: node_modules/class-utils/package.json
Adding metadata fields to: node_modules/class-utils/node_modules/define-property/package.json
Adding metadata fields to: node_modules/class-utils/node_modules/is-accessor-descriptor/package.json
Adding metadata fields to: node_modules/class-utils/node_modules/is-accessor-descriptor/node_modules/kind-of/package.json
Adding metadata fields to: node_modules/class-utils/node_modules/is-data-descriptor/package.json
Adding metadata fields to: node_modules/class-utils/node_modules/is-data-descriptor/node_modules/kind-of/package.json
Adding metadata fields to: node_modules/class-utils/node_modules/is-descriptor/package.json
Adding metadata fields to: node_modules/class-utils/node_modules/kind-of/package.json
Adding metadata fields to: node_modules/cli-boxes/package.json
Adding metadata fields to: node_modules/cli-spinners/package.json
Adding metadata fields to: node_modules/cli-truncate/package.json
Adding metadata fields to: node_modules/cliclopts/package.json
Adding metadata fields to: node_modules/codecs/package.json
Adding metadata fields to: node_modules/collection-visit/package.json
Adding metadata fields to: node_modules/color-convert/package.json
Adding metadata fields to: node_modules/color-name/package.json
Adding metadata fields to: node_modules/colors/package.json
Adding metadata fields to: node_modules/combined-stream/package.json
Adding metadata fields to: node_modules/component-emitter/package.json
Adding metadata fields to: node_modules/concat-map/package.json
Adding metadata fields to: node_modules/concat-stream/package.json
Adding metadata fields to: node_modules/configstore/package.json
Adding metadata fields to: node_modules/connections/package.json
Adding metadata fields to: node_modules/content-types/package.json
Adding metadata fields to: node_modules/copy-descriptor/package.json
Adding metadata fields to: node_modules/core-util-is/package.json
Adding metadata fields to: node_modules/corsify/package.json
Adding metadata fields to: node_modules/count-trailing-zeros/package.json
Adding metadata fields to: node_modules/create-error-class/package.json
Adding metadata fields to: node_modules/cross-spawn/package.json
Adding metadata fields to: node_modules/crypto-random-string/package.json
Adding metadata fields to: node_modules/cycle/package.json
Adding metadata fields to: node_modules/dashdash/package.json
Adding metadata fields to: node_modules/dat-dns/package.json
Adding metadata fields to: node_modules/dat-doctor/package.json
Adding metadata fields to: node_modules/dat-encoding/package.json
Adding metadata fields to: node_modules/dat-ignore/package.json
Adding metadata fields to: node_modules/dat-json/package.json
Adding metadata fields to: node_modules/dat-link-resolve/package.json
Adding metadata fields to: node_modules/dat-log/package.json
Adding metadata fields to: node_modules/dat-log/node_modules/neat-log/package.json
Adding metadata fields to: node_modules/dat-node/package.json
Adding metadata fields to: node_modules/dat-registry/package.json
Adding metadata fields to: node_modules/dat-secret-storage/package.json
Adding metadata fields to: node_modules/dat-storage/package.json
Adding metadata fields to: node_modules/dat-swarm-defaults/package.json
Adding metadata fields to: node_modules/debug/package.json
Adding metadata fields to: node_modules/decode-uri-component/package.json
Adding metadata fields to: node_modules/decompress-response/package.json
Adding metadata fields to: node_modules/deep-equal/package.json
Adding metadata fields to: node_modules/deep-extend/package.json
Adding metadata fields to: node_modules/define-property/package.json
Adding metadata fields to: node_modules/delayed-stream/package.json
Adding metadata fields to: node_modules/diffy/package.json
Adding metadata fields to: node_modules/directory-index-html/package.json
Adding metadata fields to: node_modules/discovery-channel/package.json
Adding metadata fields to: node_modules/discovery-channel/node_modules/debug/package.json
Adding metadata fields to: node_modules/discovery-channel/node_modules/ms/package.json
Adding metadata fields to: node_modules/discovery-channel/node_modules/thunky/package.json
Adding metadata fields to: node_modules/discovery-swarm/package.json
Adding metadata fields to: node_modules/discovery-swarm/node_modules/utp-native/package.json
Adding metadata fields to: node_modules/dns-discovery/package.json
Adding metadata fields to: node_modules/dns-discovery/node_modules/debug/package.json
Adding metadata fields to: node_modules/dns-discovery/node_modules/lru/package.json
Adding metadata fields to: node_modules/dns-discovery/node_modules/ms/package.json
Adding metadata fields to: node_modules/dns-packet/package.json
Adding metadata fields to: node_modules/dns-socket/package.json
Adding metadata fields to: node_modules/dom-walk/package.json
Adding metadata fields to: node_modules/dot-prop/package.json
Adding metadata fields to: node_modules/duplexer3/package.json
Adding metadata fields to: node_modules/duplexify/package.json
Adding metadata fields to: node_modules/ecc-jsbn/package.json
Adding metadata fields to: node_modules/end-of-stream/package.json
Adding metadata fields to: node_modules/escape-string-regexp/package.json
Adding metadata fields to: node_modules/execa/package.json
Adding metadata fields to: node_modules/expand-brackets/package.json
Adding metadata fields to: node_modules/expand-brackets/node_modules/debug/package.json
Adding metadata fields to: node_modules/expand-brackets/node_modules/define-property/package.json
Adding metadata fields to: node_modules/expand-brackets/node_modules/extend-shallow/package.json
Adding metadata fields to: node_modules/expand-brackets/node_modules/is-accessor-descriptor/package.json
Adding metadata fields to: node_modules/expand-brackets/node_modules/is-accessor-descriptor/node_modules/kind-of/package.json
Adding metadata fields to: node_modules/expand-brackets/node_modules/is-data-descriptor/package.json
Adding metadata fields to: node_modules/expand-brackets/node_modules/is-data-descriptor/node_modules/kind-of/package.json
Adding metadata fields to: node_modules/expand-brackets/node_modules/is-descriptor/package.json
Adding metadata fields to: node_modules/expand-brackets/node_modules/kind-of/package.json
Adding metadata fields to: node_modules/expand-brackets/node_modules/ms/package.json
Adding metadata fields to: node_modules/extend/package.json
Adding metadata fields to: node_modules/extend-shallow/package.json
Adding metadata fields to: node_modules/extend-shallow/node_modules/is-extendable/package.json
Adding metadata fields to: node_modules/extglob/package.json
Adding metadata fields to: node_modules/extglob/node_modules/define-property/package.json
Adding metadata fields to: node_modules/extglob/node_modules/extend-shallow/package.json
Adding metadata fields to: node_modules/extsprintf/package.json
Adding metadata fields to: node_modules/eyes/package.json
Adding metadata fields to: node_modules/fast-bitfield/package.json
Adding metadata fields to: node_modules/fast-deep-equal/package.json
Adding metadata fields to: node_modules/fast-json-stable-stringify/package.json
Adding metadata fields to: node_modules/fd-lock/package.json
Adding metadata fields to: node_modules/fd-lock/node_modules/napi-macros/package.json
Adding metadata fields to: node_modules/fd-read-stream/package.json
Adding metadata fields to: node_modules/figures/package.json
Adding metadata fields to: node_modules/fill-range/package.json
Adding metadata fields to: node_modules/fill-range/node_modules/extend-shallow/package.json
Adding metadata fields to: node_modules/flat-tree/package.json
Adding metadata fields to: node_modules/for-in/package.json
Adding metadata fields to: node_modules/forever-agent/package.json
Adding metadata fields to: node_modules/form-data/package.json
Adding metadata fields to: node_modules/fragment-cache/package.json
Adding metadata fields to: node_modules/from2/package.json
Adding metadata fields to: node_modules/fs.realpath/package.json
Adding metadata fields to: node_modules/get-stream/package.json
Adding metadata fields to: node_modules/get-value/package.json
Adding metadata fields to: node_modules/getpass/package.json
Adding metadata fields to: node_modules/glob/package.json
Adding metadata fields to: node_modules/global/package.json
Adding metadata fields to: node_modules/global-dirs/package.json
Adding metadata fields to: node_modules/got/package.json
Adding metadata fields to: node_modules/graceful-fs/package.json
Adding metadata fields to: node_modules/har-schema/package.json
Adding metadata fields to: node_modules/har-validator/package.json
Adding metadata fields to: node_modules/has-flag/package.json
Adding metadata fields to: node_modules/has-value/package.json
Adding metadata fields to: node_modules/has-values/package.json
Adding metadata fields to: node_modules/has-values/node_modules/kind-of/package.json
Adding metadata fields to: node_modules/http-methods/package.json
Adding metadata fields to: node_modules/http-signature/package.json
Adding metadata fields to: node_modules/hypercore/package.json
Adding metadata fields to: node_modules/hypercore/node_modules/codecs/package.json
Adding metadata fields to: node_modules/hypercore/node_modules/unordered-set/package.json
Adding metadata fields to: node_modules/hypercore-crypto/package.json
Adding metadata fields to: node_modules/hypercore-protocol/package.json
Adding metadata fields to: node_modules/hypercore-protocol/node_modules/varint/package.json
Adding metadata fields to: node_modules/hyperdrive/package.json
Adding metadata fields to: node_modules/hyperdrive-http/package.json
Adding metadata fields to: node_modules/hyperdrive-network-speed/package.json
Adding metadata fields to: node_modules/hyperdrive-network-speed/node_modules/debug/package.json
Adding metadata fields to: node_modules/i/package.json
Adding metadata fields to: node_modules/import-lazy/package.json
Adding metadata fields to: node_modules/imurmurhash/package.json
Adding metadata fields to: node_modules/inflight/package.json
Adding metadata fields to: node_modules/inherits/package.json
Adding metadata fields to: node_modules/ini/package.json
Adding metadata fields to: node_modules/inspect-custom-symbol/package.json
Adding metadata fields to: node_modules/ip/package.json
Adding metadata fields to: node_modules/is-accessor-descriptor/package.json
Adding metadata fields to: node_modules/is-buffer/package.json
Adding metadata fields to: node_modules/is-ci/package.json
Adding metadata fields to: node_modules/is-data-descriptor/package.json
Adding metadata fields to: node_modules/is-descriptor/package.json
Adding metadata fields to: node_modules/is-extendable/package.json
Adding metadata fields to: node_modules/is-fullwidth-code-point/package.json
Adding metadata fields to: node_modules/is-function/package.json
Adding metadata fields to: node_modules/is-installed-globally/package.json
Adding metadata fields to: node_modules/is-npm/package.json
Adding metadata fields to: node_modules/is-number/package.json
Adding metadata fields to: node_modules/is-number/node_modules/kind-of/package.json
Adding metadata fields to: node_modules/is-obj/package.json
Adding metadata fields to: node_modules/is-options/package.json
Adding metadata fields to: node_modules/is-path-inside/package.json
Adding metadata fields to: node_modules/is-plain-object/package.json
Adding metadata fields to: node_modules/is-redirect/package.json
Adding metadata fields to: node_modules/is-retry-allowed/package.json
Adding metadata fields to: node_modules/is-stream/package.json
Adding metadata fields to: node_modules/is-string/package.json
Adding metadata fields to: node_modules/is-typedarray/package.json
Adding metadata fields to: node_modules/is-windows/package.json
Adding metadata fields to: node_modules/isarray/package.json
Adding metadata fields to: node_modules/isexe/package.json
Adding metadata fields to: node_modules/isobject/package.json
Adding metadata fields to: node_modules/isstream/package.json
Adding metadata fields to: node_modules/iterators/package.json
Adding metadata fields to: node_modules/jsbn/package.json
Adding metadata fields to: node_modules/json-schema/package.json
Adding metadata fields to: node_modules/json-schema-traverse/package.json
Adding metadata fields to: node_modules/json-stringify-safe/package.json
Adding metadata fields to: node_modules/jsprim/package.json
Adding metadata fields to: node_modules/k-bucket/package.json
Adding metadata fields to: node_modules/k-rpc/package.json
Adding metadata fields to: node_modules/k-rpc/node_modules/k-bucket/package.json
Adding metadata fields to: node_modules/k-rpc-socket/package.json
Adding metadata fields to: node_modules/k-rpc-socket/node_modules/bencode/package.json
Adding metadata fields to: node_modules/keypress/package.json
Adding metadata fields to: node_modules/kind-of/package.json
Adding metadata fields to: node_modules/last-one-wins/package.json
Adding metadata fields to: node_modules/latest-version/package.json
Adding metadata fields to: node_modules/length-prefixed-message/package.json
Adding metadata fields to: node_modules/lodash.throttle/package.json
Adding metadata fields to: node_modules/lowercase-keys/package.json
Adding metadata fields to: node_modules/lru/package.json
Adding metadata fields to: node_modules/lru-cache/package.json
Adding metadata fields to: node_modules/make-dir/package.json
Adding metadata fields to: node_modules/map-cache/package.json
Adding metadata fields to: node_modules/map-visit/package.json
Adding metadata fields to: node_modules/memory-pager/package.json
Adding metadata fields to: node_modules/menu-string/package.json
Adding metadata fields to: node_modules/merkle-tree-stream/package.json
Adding metadata fields to: node_modules/micromatch/package.json
Adding metadata fields to: node_modules/mime/package.json
Adding metadata fields to: node_modules/mime-db/package.json
Adding metadata fields to: node_modules/mime-types/package.json
Adding metadata fields to: node_modules/mimic-response/package.json
Adding metadata fields to: node_modules/min-document/package.json
Adding metadata fields to: node_modules/minimatch/package.json
Adding metadata fields to: node_modules/minimist/package.json
Adding metadata fields to: node_modules/mirror-folder/package.json
Adding metadata fields to: node_modules/mixin-deep/package.json
Adding metadata fields to: node_modules/mixin-deep/node_modules/is-extendable/package.json
Adding metadata fields to: node_modules/mkdirp/package.json
Adding metadata fields to: node_modules/mkdirp/node_modules/minimist/package.json
Adding metadata fields to: node_modules/ms/package.json
Adding metadata fields to: node_modules/multi-random-access/package.json
Adding metadata fields to: node_modules/multicast-dns/package.json
Adding metadata fields to: node_modules/multistream/package.json
Adding metadata fields to: node_modules/mute-stream/package.json
Adding metadata fields to: node_modules/mutexify/package.json
Adding metadata fields to: node_modules/nan/package.json
Adding metadata fields to: node_modules/nanoassert/package.json
Adding metadata fields to: node_modules/nanobus/package.json
Adding metadata fields to: node_modules/nanoguard/package.json
Adding metadata fields to: node_modules/nanomatch/package.json
Adding metadata fields to: node_modules/nanoscheduler/package.json
Adding metadata fields to: node_modules/nanotiming/package.json
Adding metadata fields to: node_modules/napi-macros/package.json
Adding metadata fields to: node_modules/ncp/package.json
Adding metadata fields to: node_modules/neat-input/package.json
Adding metadata fields to: node_modules/neat-log/package.json
Adding metadata fields to: node_modules/neat-spinner/package.json
Adding metadata fields to: node_modules/neat-tasks/package.json
Adding metadata fields to: node_modules/nets/package.json
Adding metadata fields to: node_modules/network-address/package.json
Adding metadata fields to: node_modules/node-gyp-build/package.json
Adding metadata fields to: node_modules/normalize-path/package.json
Adding metadata fields to: node_modules/npm-run-path/package.json
Adding metadata fields to: node_modules/oauth-sign/package.json
Adding metadata fields to: node_modules/object-copy/package.json
Adding metadata fields to: node_modules/object-copy/node_modules/define-property/package.json
Adding metadata fields to: node_modules/object-copy/node_modules/is-accessor-descriptor/package.json
Adding metadata fields to: node_modules/object-copy/node_modules/is-data-descriptor/package.json
Adding metadata fields to: node_modules/object-copy/node_modules/is-descriptor/package.json
Adding metadata fields to: node_modules/object-copy/node_modules/is-descriptor/node_modules/kind-of/package.json
Adding metadata fields to: node_modules/object-copy/node_modules/kind-of/package.json
Adding metadata fields to: node_modules/object-visit/package.json
Adding metadata fields to: node_modules/object.pick/package.json
Adding metadata fields to: node_modules/once/package.json
Adding metadata fields to: node_modules/os-homedir/package.json
Adding metadata fields to: node_modules/p-finally/package.json
Adding metadata fields to: node_modules/package-json/package.json
Adding metadata fields to: node_modules/parse-headers/package.json
Adding metadata fields to: node_modules/pascalcase/package.json
Adding metadata fields to: node_modules/path-is-absolute/package.json
Adding metadata fields to: node_modules/path-is-inside/package.json
Adding metadata fields to: node_modules/path-key/package.json
Adding metadata fields to: node_modules/performance-now/package.json
Adding metadata fields to: node_modules/pify/package.json
Adding metadata fields to: node_modules/pkginfo/package.json
Adding metadata fields to: node_modules/posix-character-classes/package.json
Adding metadata fields to: node_modules/prepend-http/package.json
Adding metadata fields to: node_modules/prettier-bytes/package.json
Adding metadata fields to: node_modules/pretty-hash/package.json
Adding metadata fields to: node_modules/process/package.json
Adding metadata fields to: node_modules/process-nextick-args/package.json
Adding metadata fields to: node_modules/progress-string/package.json
Adding metadata fields to: node_modules/prompt/package.json
Adding metadata fields to: node_modules/protocol-buffers-encodings/package.json
Adding metadata fields to: node_modules/protocol-buffers-encodings/node_modules/varint/package.json
Adding metadata fields to: node_modules/pseudomap/package.json
Adding metadata fields to: node_modules/psl/package.json
Adding metadata fields to: node_modules/pump/package.json
Adding metadata fields to: node_modules/punycode/package.json
Adding metadata fields to: node_modules/qs/package.json
Adding metadata fields to: node_modules/random-access-file/package.json
Adding metadata fields to: node_modules/random-access-memory/package.json
Adding metadata fields to: node_modules/random-access-storage/package.json
Adding metadata fields to: node_modules/randombytes/package.json
Adding metadata fields to: node_modules/range-parser/package.json
Adding metadata fields to: node_modules/rc/package.json
Adding metadata fields to: node_modules/read/package.json
Adding metadata fields to: node_modules/readable-stream/package.json
Adding metadata fields to: node_modules/readable-stream/node_modules/safe-buffer/package.json
Adding metadata fields to: node_modules/recursive-watch/package.json
Adding metadata fields to: node_modules/regex-not/package.json
Adding metadata fields to: node_modules/registry-auth-token/package.json
Adding metadata fields to: node_modules/registry-url/package.json
Adding metadata fields to: node_modules/remove-array-items/package.json
Adding metadata fields to: node_modules/remove-trailing-separator/package.json
Adding metadata fields to: node_modules/repeat-element/package.json
Adding metadata fields to: node_modules/repeat-string/package.json
Adding metadata fields to: node_modules/request/package.json
Adding metadata fields to: node_modules/resolve-url/package.json
Adding metadata fields to: node_modules/ret/package.json
Adding metadata fields to: node_modules/revalidator/package.json
Adding metadata fields to: node_modules/rimraf/package.json
Adding metadata fields to: node_modules/run-series/package.json
Adding metadata fields to: node_modules/rusha/package.json
Adding metadata fields to: node_modules/safe-buffer/package.json
Adding metadata fields to: node_modules/safe-regex/package.json
Adding metadata fields to: node_modules/safer-buffer/package.json
Adding metadata fields to: node_modules/semver/package.json
Adding metadata fields to: node_modules/semver-diff/package.json
Adding metadata fields to: node_modules/set-value/package.json
Adding metadata fields to: node_modules/set-value/node_modules/extend-shallow/package.json
Adding metadata fields to: node_modules/shebang-command/package.json
Adding metadata fields to: node_modules/shebang-regex/package.json
Adding metadata fields to: node_modules/signal-exit/package.json
Adding metadata fields to: node_modules/signed-varint/package.json
Adding metadata fields to: node_modules/signed-varint/node_modules/varint/package.json
Adding metadata fields to: node_modules/simple-concat/package.json
Adding metadata fields to: node_modules/simple-get/package.json
Adding metadata fields to: node_modules/simple-sha1/package.json
Adding metadata fields to: node_modules/siphash24/package.json
Adding metadata fields to: node_modules/slice-ansi/package.json
Adding metadata fields to: node_modules/snapdragon/package.json
Adding metadata fields to: node_modules/snapdragon/node_modules/debug/package.json
Adding metadata fields to: node_modules/snapdragon/node_modules/define-property/package.json
Adding metadata fields to: node_modules/snapdragon/node_modules/extend-shallow/package.json
Adding metadata fields to: node_modules/snapdragon/node_modules/is-accessor-descriptor/package.json
Adding metadata fields to: node_modules/snapdragon/node_modules/is-accessor-descriptor/node_modules/kind-of/package.json
Adding metadata fields to: node_modules/snapdragon/node_modules/is-data-descriptor/package.json
Adding metadata fields to: node_modules/snapdragon/node_modules/is-data-descriptor/node_modules/kind-of/package.json
Adding metadata fields to: node_modules/snapdragon/node_modules/is-descriptor/package.json
Adding metadata fields to: node_modules/snapdragon/node_modules/kind-of/package.json
Adding metadata fields to: node_modules/snapdragon/node_modules/ms/package.json
Adding metadata fields to: node_modules/snapdragon-node/package.json
Adding metadata fields to: node_modules/snapdragon-node/node_modules/define-property/package.json
Adding metadata fields to: node_modules/snapdragon-util/package.json
Adding metadata fields to: node_modules/snapdragon-util/node_modules/kind-of/package.json
Adding metadata fields to: node_modules/sodium-javascript/package.json
Adding metadata fields to: node_modules/sodium-native/package.json
Adding metadata fields to: node_modules/sodium-native/node_modules/node-gyp-build/package.json
Adding metadata fields to: node_modules/sodium-universal/package.json
Adding metadata fields to: node_modules/sorted-array-functions/package.json
Adding metadata fields to: node_modules/sorted-indexof/package.json
Adding metadata fields to: node_modules/source-map/package.json
Adding metadata fields to: node_modules/source-map-resolve/package.json
Adding metadata fields to: node_modules/source-map-url/package.json
Adding metadata fields to: node_modules/sparse-bitfield/package.json
Adding metadata fields to: node_modules/speedometer/package.json
Adding metadata fields to: node_modules/split-string/package.json
Adding metadata fields to: node_modules/sshpk/package.json
Adding metadata fields to: node_modules/stack-trace/package.json
Adding metadata fields to: node_modules/static-extend/package.json
Adding metadata fields to: node_modules/static-extend/node_modules/define-property/package.json
Adding metadata fields to: node_modules/static-extend/node_modules/is-accessor-descriptor/package.json
Adding metadata fields to: node_modules/static-extend/node_modules/is-accessor-descriptor/node_modules/kind-of/package.json
Adding metadata fields to: node_modules/static-extend/node_modules/is-data-descriptor/package.json
Adding metadata fields to: node_modules/static-extend/node_modules/is-data-descriptor/node_modules/kind-of/package.json
Adding metadata fields to: node_modules/static-extend/node_modules/is-descriptor/package.json
Adding metadata fields to: node_modules/static-extend/node_modules/kind-of/package.json
Adding metadata fields to: node_modules/stream-collector/package.json
Adding metadata fields to: node_modules/stream-each/package.json
Adding metadata fields to: node_modules/stream-parser/package.json
Adding metadata fields to: node_modules/stream-parser/node_modules/debug/package.json
Adding metadata fields to: node_modules/stream-parser/node_modules/ms/package.json
Adding metadata fields to: node_modules/stream-shift/package.json
Adding metadata fields to: node_modules/string-width/package.json
Adding metadata fields to: node_modules/string_decoder/package.json
Adding metadata fields to: node_modules/string_decoder/node_modules/safe-buffer/package.json
Adding metadata fields to: node_modules/strip-ansi/package.json
Adding metadata fields to: node_modules/strip-eof/package.json
Adding metadata fields to: node_modules/strip-json-comments/package.json
Adding metadata fields to: node_modules/subcommand/package.json
Adding metadata fields to: node_modules/supports-color/package.json
Adding metadata fields to: node_modules/term-size/package.json
Adding metadata fields to: node_modules/throttle/package.json
Adding metadata fields to: node_modules/thunky/package.json
Adding metadata fields to: node_modules/timed-out/package.json
Adding metadata fields to: node_modules/timeout-refresh/package.json
Adding metadata fields to: node_modules/to-buffer/package.json
Adding metadata fields to: node_modules/to-object-path/package.json
Adding metadata fields to: node_modules/to-object-path/node_modules/kind-of/package.json
Adding metadata fields to: node_modules/to-regex/package.json
Adding metadata fields to: node_modules/to-regex-range/package.json
Adding metadata fields to: node_modules/toiletdb/package.json
Adding metadata fields to: node_modules/toiletdb/node_modules/debug/package.json
Adding metadata fields to: node_modules/toiletdb/node_modules/ms/package.json
Adding metadata fields to: node_modules/tough-cookie/package.json
Adding metadata fields to: node_modules/tough-cookie/node_modules/punycode/package.json
Adding metadata fields to: node_modules/township-client/package.json
Adding metadata fields to: node_modules/township-client/node_modules/is-number/package.json
Adding metadata fields to: node_modules/township-client/node_modules/kind-of/package.json
Adding metadata fields to: node_modules/ttl/package.json
Adding metadata fields to: node_modules/tunnel-agent/package.json
Adding metadata fields to: node_modules/tweetnacl/package.json
Adding metadata fields to: node_modules/typedarray/package.json
Adding metadata fields to: node_modules/uint64be/package.json
Adding metadata fields to: node_modules/union-value/package.json
Adding metadata fields to: node_modules/unique-string/package.json
Adding metadata fields to: node_modules/unixify/package.json
Adding metadata fields to: node_modules/unordered-array-remove/package.json
Adding metadata fields to: node_modules/unordered-set/package.json
Adding metadata fields to: node_modules/unset-value/package.json
Adding metadata fields to: node_modules/unset-value/node_modules/has-value/package.json
Adding metadata fields to: node_modules/unset-value/node_modules/has-value/node_modules/isobject/package.json
Adding metadata fields to: node_modules/unset-value/node_modules/has-values/package.json
Adding metadata fields to: node_modules/untildify/package.json
Adding metadata fields to: node_modules/unzip-response/package.json
Adding metadata fields to: node_modules/update-notifier/package.json
Adding metadata fields to: node_modules/uri-js/package.json
Adding metadata fields to: node_modules/urix/package.json
Adding metadata fields to: node_modules/url-parse-lax/package.json
Adding metadata fields to: node_modules/use/package.json
Adding metadata fields to: node_modules/util-deprecate/package.json
Adding metadata fields to: node_modules/utile/package.json
Adding metadata fields to: node_modules/utp-native/package.json
Adding metadata fields to: node_modules/utp-native/node_modules/node-gyp-build/package.json
Adding metadata fields to: node_modules/utp-native/node_modules/readable-stream/package.json
Adding metadata fields to: node_modules/utp-native/node_modules/unordered-set/package.json
Adding metadata fields to: node_modules/uuid/package.json
Adding metadata fields to: node_modules/varint/package.json
Adding metadata fields to: node_modules/verror/package.json
Adding metadata fields to: node_modules/which/package.json
Adding metadata fields to: node_modules/widest-line/package.json
Adding metadata fields to: node_modules/winston/package.json
Adding metadata fields to: node_modules/winston/node_modules/async/package.json
Adding metadata fields to: node_modules/winston/node_modules/colors/package.json
Adding metadata fields to: node_modules/winston/node_modules/pkginfo/package.json
Adding metadata fields to: node_modules/wrappy/package.json
Adding metadata fields to: node_modules/write-file-atomic/package.json
Adding metadata fields to: node_modules/xdg-basedir/package.json
Adding metadata fields to: node_modules/xhr/package.json
Adding metadata fields to: node_modules/xsalsa20/package.json
Adding metadata fields to: node_modules/xtend/package.json
Adding metadata fields to: node_modules/yallist/package.json

> utp-native@1.7.3 install /nix/store/f3z7yqigrvp7lzvqfrd5jpyrcydhnj87-node_dat-13.13.1/lib/node_modules/dat/node_modules/discovery-swarm/node_modules/utp-native
> node-gyp-build

make: Entering directory '/nix/store/f3z7yqigrvp7lzvqfrd5jpyrcydhnj87-node_dat-13.13.1/lib/node_modules/dat/node_modules/discovery-swarm/node_modules/utp-native/build'
  CXX(target) Release/obj.target/libutp/deps/libutp/utp_internal.o
../deps/libutp/utp_internal.cpp: In function 'size_t utp_process_incoming(UTPSocket*, const byte*, size_t, bool)':
../deps/libutp/utp_internal.cpp:1970:34: warning: comparison of integer expressions of different signedness: 'int' and 'uint32' {aka 'unsigned int'} [-Wsign-compare]
   if (conn->mtu_probe_seq && seq == conn->mtu_probe_seq) {
                              ~~~~^~~~~~~~~~~~~~~~~~~~~~
  CXX(target) Release/obj.target/libutp/deps/libutp/utp_utils.o
  CXX(target) Release/obj.target/libutp/deps/libutp/utp_hash.o
  CXX(target) Release/obj.target/libutp/deps/libutp/utp_callbacks.o
  CXX(target) Release/obj.target/libutp/deps/libutp/utp_api.o
  CXX(target) Release/obj.target/libutp/deps/libutp/utp_packedsockaddr.o
  AR(target) Release/obj.target/deps/utp.a
  COPY Release/utp.a
  CXX(target) Release/obj.target/utp/src/utp_uv.o
In file included from ../src/utp_uv.cc:2:
../../../../nan/nan.h: In function 'void Nan::AsyncQueueWorker(Nan::AsyncWorker*)':
../../../../nan/nan.h:2298:62: warning: cast between incompatible function types from 'void (*)(uv_work_t*)' {aka 'void (*)(uv_work_s*)'} to 'uv_after_work_cb' {aka 'void (*)(uv_work_s*, int)'} [-Wcast-function-type]
     , reinterpret_cast<uv_after_work_cb>(AsyncExecuteComplete)
                                                              ^
In file included from /nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/src/node.h:63,
                 from ../../../../nan/nan.h:54,
                 from ../src/utp_uv.cc:2:
/nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/deps/v8/include/v8.h: In instantiation of 'void v8::PersistentBase<T>::SetWeak(P*, typename v8::WeakCallbackInfo<P>::Callback, v8::WeakCallbackType) [with P = node::ObjectWrap; T = v8::Object; typename v8::WeakCallbackInfo<P>::Callback = void (*)(const v8::WeakCallbackInfo<node::ObjectWrap>&)]':
/nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/src/node_object_wrap.h:84:78:   required from here
/nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/deps/v8/include/v8.h:9502:16: warning: cast between incompatible function types from 'v8::WeakCallbackInfo<node::ObjectWrap>::Callback' {aka 'void (*)(const v8::WeakCallbackInfo<node::ObjectWrap>&)'} to 'Callback' {aka 'void (*)(const v8::WeakCallbackInfo<void>&)'} [-Wcast-function-type]
                reinterpret_cast<Callback>(callback), type);
                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/deps/v8/include/v8.h: In instantiation of 'void v8::PersistentBase<T>::SetWeak(P*, typename v8::WeakCallbackInfo<P>::Callback, v8::WeakCallbackType) [with P = Nan::ObjectWrap; T = v8::Object; typename v8::WeakCallbackInfo<P>::Callback = void (*)(const v8::WeakCallbackInfo<Nan::ObjectWrap>&)]':
../../../../nan/nan_object_wrap.h:65:61:   required from here
/nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/deps/v8/include/v8.h:9502:16: warning: cast between incompatible function types from 'v8::WeakCallbackInfo<Nan::ObjectWrap>::Callback' {aka 'void (*)(const v8::WeakCallbackInfo<Nan::ObjectWrap>&)'} to 'Callback' {aka 'void (*)(const v8::WeakCallbackInfo<void>&)'} [-Wcast-function-type]
../src/utp_uv.cc: At global scope:
../src/utp_uv.cc:219:1: warning: 'uint64 on_utp_schedule_ack(utp_callback_arguments*)' defined but not used [-Wunused-function]
 on_utp_schedule_ack (utp_callback_arguments *a) {
 ^~~~~~~~~~~~~~~~~~~
  CXX(target) Release/obj.target/utp/src/socket_wrap.o
In file included from ../src/socket_wrap.h:4,
                 from ../src/socket_wrap.cc:1:
../../../../nan/nan.h: In function 'void Nan::AsyncQueueWorker(Nan::AsyncWorker*)':
../../../../nan/nan.h:2298:62: warning: cast between incompatible function types from 'void (*)(uv_work_t*)' {aka 'void (*)(uv_work_s*)'} to 'uv_after_work_cb' {aka 'void (*)(uv_work_s*, int)'} [-Wcast-function-type]
     , reinterpret_cast<uv_after_work_cb>(AsyncExecuteComplete)
                                                              ^
../src/socket_wrap.cc: In member function 'int SocketWrap::Drain()':
../src/socket_wrap.cc:69:40: warning: 'v8::Local<v8::Value> Nan::Callback::Call(v8::Local<v8::Object>, int, v8::Local<v8::Value>*) const' is deprecated [-Wdeprecated-declarations]
       this->on_drain->Call(ctx, 0, NULL);
                                        ^
In file included from ../src/socket_wrap.h:4,
                 from ../src/socket_wrap.cc:1:
../../../../nan/nan.h:1718:3: note: declared here
   Call(v8::Local<v8::Object> target
   ^~~~
../src/socket_wrap.cc: In static member function 'static Nan::NAN_METHOD_RETURN_TYPE SocketWrap::Context(Nan::NAN_METHOD_ARGS_TYPE)':
../src/socket_wrap.cc:99:45: warning: 'v8::Local<v8::Object> v8::Value::ToObject() const' is deprecated: Use maybe version [-Wdeprecated-declarations]
   Local<Object> context = info[0]->ToObject();
                                             ^
In file included from /nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/src/node.h:63,
                 from ../../../../nan/nan.h:54,
                 from ../src/socket_wrap.h:4,
                 from ../src/socket_wrap.cc:1:
/nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/deps/v8/include/v8.h:10046:15: note: declared here
 Local<Object> Value::ToObject() const {
               ^~~~~
../src/socket_wrap.cc: In static member function 'static Nan::NAN_METHOD_RETURN_TYPE SocketWrap::Write(Nan::NAN_METHOD_ARGS_TYPE)':
../src/socket_wrap.cc:113:43: warning: 'v8::Local<v8::Object> v8::Value::ToObject() const' is deprecated: Use maybe version [-Wdeprecated-declarations]
   Local<Value> buffer = info[0]->ToObject();
                                           ^
In file included from /nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/src/node.h:63,
                 from ../../../../nan/nan.h:54,
                 from ../src/socket_wrap.h:4,
                 from ../src/socket_wrap.cc:1:
/nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/deps/v8/include/v8.h:10046:15: note: declared here
 Local<Object> Value::ToObject() const {
               ^~~~~
../src/socket_wrap.cc: In static member function 'static Nan::NAN_METHOD_RETURN_TYPE SocketWrap::Writev(Nan::NAN_METHOD_ARGS_TYPE)':
../src/socket_wrap.cc:141:61: warning: 'v8::Local<v8::Object> v8::Value::ToObject() const' is deprecated: Use maybe version [-Wdeprecated-declarations]
     Local<Value> buffer = Nan::Get(writes->Get(i)->ToObject(), chunk).ToLocalChecked();
                                                             ^
In file included from /nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/src/node.h:63,
                 from ../../../../nan/nan.h:54,
                 from ../src/socket_wrap.h:4,
                 from ../src/socket_wrap.cc:1:
/nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/deps/v8/include/v8.h:10046:15: note: declared here
 Local<Object> Value::ToObject() const {
               ^~~~~
/nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/deps/v8/include/v8.h: In instantiation of 'void v8::PersistentBase<T>::SetWeak(P*, typename v8::WeakCallbackInfo<P>::Callback, v8::WeakCallbackType) [with P = node::ObjectWrap; T = v8::Object; typename v8::WeakCallbackInfo<P>::Callback = void (*)(const v8::WeakCallbackInfo<node::ObjectWrap>&)]':
/nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/src/node_object_wrap.h:84:78:   required from here
/nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/deps/v8/include/v8.h:9502:16: warning: cast between incompatible function types from 'v8::WeakCallbackInfo<node::ObjectWrap>::Callback' {aka 'void (*)(const v8::WeakCallbackInfo<node::ObjectWrap>&)'} to 'Callback' {aka 'void (*)(const v8::WeakCallbackInfo<void>&)'} [-Wcast-function-type]
                reinterpret_cast<Callback>(callback), type);
                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/deps/v8/include/v8.h: In instantiation of 'void v8::PersistentBase<T>::SetWeak(P*, typename v8::WeakCallbackInfo<P>::Callback, v8::WeakCallbackType) [with P = Nan::ObjectWrap; T = v8::Object; typename v8::WeakCallbackInfo<P>::Callback = void (*)(const v8::WeakCallbackInfo<Nan::ObjectWrap>&)]':
../../../../nan/nan_object_wrap.h:65:61:   required from here
/nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/deps/v8/include/v8.h:9502:16: warning: cast between incompatible function types from 'v8::WeakCallbackInfo<Nan::ObjectWrap>::Callback' {aka 'void (*)(const v8::WeakCallbackInfo<Nan::ObjectWrap>&)'} to 'Callback' {aka 'void (*)(const v8::WeakCallbackInfo<void>&)'} [-Wcast-function-type]
  CXX(target) Release/obj.target/utp/src/utp_wrap.o
In file included from ../src/utp_wrap.h:4,
                 from ../src/utp_wrap.cc:1:
../../../../nan/nan.h: In function 'void Nan::AsyncQueueWorker(Nan::AsyncWorker*)':
../../../../nan/nan.h:2298:62: warning: cast between incompatible function types from 'void (*)(uv_work_t*)' {aka 'void (*)(uv_work_s*)'} to 'uv_after_work_cb' {aka 'void (*)(uv_work_s*, int)'} [-Wcast-function-type]
     , reinterpret_cast<uv_after_work_cb>(AsyncExecuteComplete)
                                                              ^
../src/utp_wrap.cc: In function 'void callback_on_message(utp_uv_t*, char*, size_t, int, char*)':
../src/utp_wrap.cc:25:38: warning: 'v8::Local<v8::Value> Nan::Callback::Call(v8::Local<v8::Object>, int, v8::Local<v8::Value>*) const' is deprecated [-Wdeprecated-declarations]
   wrap->on_message->Call(ctx, 2, argv);
                                      ^
In file included from ../src/utp_wrap.h:4,
                 from ../src/utp_wrap.cc:1:
../../../../nan/nan.h:1718:3: note: declared here
   Call(v8::Local<v8::Object> target
   ^~~~
../src/utp_wrap.cc: In function 'void callback_on_send(utp_uv_t*, uv_udp_send_t*, int)':
../src/utp_wrap.cc:39:35: warning: 'v8::Local<v8::Value> Nan::Callback::Call(v8::Local<v8::Object>, int, v8::Local<v8::Value>*) const' is deprecated [-Wdeprecated-declarations]
   wrap->on_send->Call(ctx, 2, argv);
                                   ^
In file included from ../src/utp_wrap.h:4,
                 from ../src/utp_wrap.cc:1:
../../../../nan/nan.h:1718:3: note: declared here
   Call(v8::Local<v8::Object> target
   ^~~~
../src/utp_wrap.cc: In function 'void callback_on_close(utp_uv_t*)':
../src/utp_wrap.cc:49:36: warning: 'v8::Local<v8::Value> Nan::Callback::Call(v8::Local<v8::Object>, int, v8::Local<v8::Value>*) const' is deprecated [-Wdeprecated-declarations]
   wrap->on_close->Call(ctx, 0, NULL);
                                    ^
In file included from ../src/utp_wrap.h:4,
                 from ../src/utp_wrap.cc:1:
../../../../nan/nan.h:1718:3: note: declared here
   Call(v8::Local<v8::Object> target
   ^~~~
../src/utp_wrap.cc: In function 'void callback_on_error(utp_uv_t*)':
../src/utp_wrap.cc:59:36: warning: 'v8::Local<v8::Value> Nan::Callback::Call(v8::Local<v8::Object>, int, v8::Local<v8::Value>*) const' is deprecated [-Wdeprecated-declarations]
   wrap->on_error->Call(ctx, 0, NULL);
                                    ^
In file included from ../src/utp_wrap.h:4,
                 from ../src/utp_wrap.cc:1:
../../../../nan/nan.h:1718:3: note: declared here
   Call(v8::Local<v8::Object> target
   ^~~~
../src/utp_wrap.cc: In function 'void callback_on_socket_read(utp_uv_t*, utp_socket*, char*, size_t)':
../src/utp_wrap.cc:72:35: warning: 'v8::Local<v8::Value> Nan::Callback::Call(v8::Local<v8::Object>, int, v8::Local<v8::Value>*) const' is deprecated [-Wdeprecated-declarations]
   wrap->on_data->Call(ctx, 1, argv);
                                   ^
In file included from ../src/utp_wrap.h:4,
                 from ../src/utp_wrap.cc:1:
../../../../nan/nan.h:1718:3: note: declared here
   Call(v8::Local<v8::Object> target
   ^~~~
../src/utp_wrap.cc: In function 'void callback_on_socket_end(utp_uv_t*, utp_socket*)':
../src/utp_wrap.cc:86:34: warning: 'v8::Local<v8::Value> Nan::Callback::Call(v8::Local<v8::Object>, int, v8::Local<v8::Value>*) const' is deprecated [-Wdeprecated-declarations]
   wrap->on_end->Call(ctx, 0, NULL);
                                  ^
In file included from ../src/utp_wrap.h:4,
                 from ../src/utp_wrap.cc:1:
../../../../nan/nan.h:1718:3: note: declared here
   Call(v8::Local<v8::Object> target
   ^~~~
../src/utp_wrap.cc: In function 'void callback_on_socket_error(utp_uv_t*, utp_socket*, int)':
../src/utp_wrap.cc:107:36: warning: 'v8::Local<v8::Value> Nan::Callback::Call(v8::Local<v8::Object>, int, v8::Local<v8::Value>*) const' is deprecated [-Wdeprecated-declarations]
   wrap->on_error->Call(ctx, 1, argv);
                                    ^
In file included from ../src/utp_wrap.h:4,
                 from ../src/utp_wrap.cc:1:
../../../../nan/nan.h:1718:3: note: declared here
   Call(v8::Local<v8::Object> target
   ^~~~
../src/utp_wrap.cc: In function 'void callback_on_socket_close(utp_uv_t*, utp_socket*)':
../src/utp_wrap.cc:117:36: warning: 'v8::Local<v8::Value> Nan::Callback::Call(v8::Local<v8::Object>, int, v8::Local<v8::Value>*) const' is deprecated [-Wdeprecated-declarations]
   wrap->on_close->Call(ctx, 0, NULL);
                                    ^
In file included from ../src/utp_wrap.h:4,
                 from ../src/utp_wrap.cc:1:
../../../../nan/nan.h:1718:3: note: declared here
   Call(v8::Local<v8::Object> target
   ^~~~
../src/utp_wrap.cc: In function 'void callback_on_socket_connect(utp_uv_t*, utp_socket*)':
../src/utp_wrap.cc:129:38: warning: 'v8::Local<v8::Value> Nan::Callback::Call(v8::Local<v8::Object>, int, v8::Local<v8::Value>*) const' is deprecated [-Wdeprecated-declarations]
   wrap->on_connect->Call(ctx, 0, NULL);
                                      ^
In file included from ../src/utp_wrap.h:4,
                 from ../src/utp_wrap.cc:1:
../../../../nan/nan.h:1718:3: note: declared here
   Call(v8::Local<v8::Object> target
   ^~~~
../src/utp_wrap.cc: In function 'void callback_on_socket(utp_uv_t*, utp_socket*)':
../src/utp_wrap.cc:144:89: warning: 'v8::Local<v8::Object> v8::Value::ToObject() const' is deprecated: Use maybe version [-Wdeprecated-declarations]
   SocketWrap *socket_unwrap = Nan::ObjectWrap::Unwrap<SocketWrap>(socket_wrap->ToObject());
                                                                                         ^
In file included from /nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/src/node.h:63,
                 from ../../../../nan/nan.h:54,
                 from ../src/utp_wrap.h:4,
                 from ../src/utp_wrap.cc:1:
/nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/deps/v8/include/v8.h:10046:15: note: declared here
 Local<Object> Value::ToObject() const {
               ^~~~~
../src/utp_wrap.cc:149:37: warning: 'v8::Local<v8::Value> Nan::Callback::Call(v8::Local<v8::Object>, int, v8::Local<v8::Value>*) const' is deprecated [-Wdeprecated-declarations]
   wrap->on_socket->Call(ctx, 1, argv);
                                     ^
In file included from ../src/utp_wrap.h:4,
                 from ../src/utp_wrap.cc:1:
../../../../nan/nan.h:1718:3: note: declared here
   Call(v8::Local<v8::Object> target
   ^~~~
../src/utp_wrap.cc: In static member function 'static Nan::NAN_METHOD_RETURN_TYPE UTPWrap::Bind(Nan::NAN_METHOD_ARGS_TYPE)':
../src/utp_wrap.cc:205:35: warning: 'uint32_t v8::Value::Uint32Value() const' is deprecated: Use maybe version [-Wdeprecated-declarations]
   int port = info[0]->Uint32Value();
                                   ^
In file included from /nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/deps/v8/include/v8.h:26,
                 from /nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/src/node.h:63,
                 from ../../../../nan/nan.h:54,
                 from ../src/utp_wrap.h:4,
                 from ../src/utp_wrap.cc:1:
/nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/deps/v8/include/v8.h:2477:47: note: declared here
   V8_DEPRECATED("Use maybe version", uint32_t Uint32Value() const);
                                               ^~~~~~~~~~~
/nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/deps/v8/include/v8config.h:324:3: note: in definition of macro 'V8_DEPRECATED'
   declarator __attribute__((deprecated(message)))
   ^~~~~~~~~~
../src/utp_wrap.cc: In static member function 'static Nan::NAN_METHOD_RETURN_TYPE UTPWrap::Context(Nan::NAN_METHOD_ARGS_TYPE)':
../src/utp_wrap.cc:218:45: warning: 'v8::Local<v8::Object> v8::Value::ToObject() const' is deprecated: Use maybe version [-Wdeprecated-declarations]
   Local<Object> context = info[0]->ToObject();
                                             ^
In file included from /nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/src/node.h:63,
                 from ../../../../nan/nan.h:54,
                 from ../src/utp_wrap.h:4,
                 from ../src/utp_wrap.cc:1:
/nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/deps/v8/include/v8.h:10046:15: note: declared here
 Local<Object> Value::ToObject() const {
               ^~~~~
../src/utp_wrap.cc: In static member function 'static Nan::NAN_METHOD_RETURN_TYPE UTPWrap::MaxSockets(Nan::NAN_METHOD_ARGS_TYPE)':
../src/utp_wrap.cc:250:55: warning: 'uint32_t v8::Value::Uint32Value() const' is deprecated: Use maybe version [-Wdeprecated-declarations]
   handle->max_sockets = (size_t) info[0]->Uint32Value();
                                                       ^
In file included from /nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/deps/v8/include/v8.h:26,
                 from /nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/src/node.h:63,
                 from ../../../../nan/nan.h:54,
                 from ../src/utp_wrap.h:4,
                 from ../src/utp_wrap.cc:1:
/nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/deps/v8/include/v8.h:2477:47: note: declared here
   V8_DEPRECATED("Use maybe version", uint32_t Uint32Value() const);
                                               ^~~~~~~~~~~
/nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/deps/v8/include/v8config.h:324:3: note: in definition of macro 'V8_DEPRECATED'
   declarator __attribute__((deprecated(message)))
   ^~~~~~~~~~
../src/utp_wrap.cc: In static member function 'static Nan::NAN_METHOD_RETURN_TYPE UTPWrap::Send(Nan::NAN_METHOD_ARGS_TYPE)':
../src/utp_wrap.cc:257:45: warning: 'uint32_t v8::Value::Uint32Value() const' is deprecated: Use maybe version [-Wdeprecated-declarations]
   size_t id = (size_t) info[0]->Uint32Value();
                                             ^
In file included from /nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/deps/v8/include/v8.h:26,
                 from /nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/src/node.h:63,
                 from ../../../../nan/nan.h:54,
                 from ../src/utp_wrap.h:4,
                 from ../src/utp_wrap.cc:1:
/nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/deps/v8/include/v8.h:2477:47: note: declared here
   V8_DEPRECATED("Use maybe version", uint32_t Uint32Value() const);
                                               ^~~~~~~~~~~
/nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/deps/v8/include/v8config.h:324:3: note: in definition of macro 'V8_DEPRECATED'
   declarator __attribute__((deprecated(message)))
   ^~~~~~~~~~
../src/utp_wrap.cc:259:44: warning: 'v8::Local<v8::Object> v8::Value::ToObject() const' is deprecated: Use maybe version [-Wdeprecated-declarations]
   Local<Object> buffer = info[1]->ToObject();
                                            ^
In file included from /nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/src/node.h:63,
                 from ../../../../nan/nan.h:54,
                 from ../src/utp_wrap.h:4,
                 from ../src/utp_wrap.cc:1:
/nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/deps/v8/include/v8.h:10046:15: note: declared here
 Local<Object> Value::ToObject() const {
               ^~~~~
../src/utp_wrap.cc:260:37: warning: 'uint32_t v8::Value::Uint32Value() const' is deprecated: Use maybe version [-Wdeprecated-declarations]
   int offset = info[2]->Uint32Value();
                                     ^
In file included from /nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/deps/v8/include/v8.h:26,
                 from /nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/src/node.h:63,
                 from ../../../../nan/nan.h:54,
                 from ../src/utp_wrap.h:4,
                 from ../src/utp_wrap.cc:1:
/nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/deps/v8/include/v8.h:2477:47: note: declared here
   V8_DEPRECATED("Use maybe version", uint32_t Uint32Value() const);
                                               ^~~~~~~~~~~
/nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/deps/v8/include/v8config.h:324:3: note: in definition of macro 'V8_DEPRECATED'
   declarator __attribute__((deprecated(message)))
   ^~~~~~~~~~
../src/utp_wrap.cc:261:34: warning: 'uint32_t v8::Value::Uint32Value() const' is deprecated: Use maybe version [-Wdeprecated-declarations]
   int len = info[3]->Uint32Value();
                                  ^
In file included from /nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/deps/v8/include/v8.h:26,
                 from /nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/src/node.h:63,
                 from ../../../../nan/nan.h:54,
                 from ../src/utp_wrap.h:4,
                 from ../src/utp_wrap.cc:1:
/nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/deps/v8/include/v8.h:2477:47: note: declared here
   V8_DEPRECATED("Use maybe version", uint32_t Uint32Value() const);
                                               ^~~~~~~~~~~
/nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/deps/v8/include/v8config.h:324:3: note: in definition of macro 'V8_DEPRECATED'
   declarator __attribute__((deprecated(message)))
   ^~~~~~~~~~
../src/utp_wrap.cc:262:35: warning: 'uint32_t v8::Value::Uint32Value() const' is deprecated: Use maybe version [-Wdeprecated-declarations]
   int port = info[4]->Uint32Value();
                                   ^
In file included from /nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/deps/v8/include/v8.h:26,
                 from /nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/src/node.h:63,
                 from ../../../../nan/nan.h:54,
                 from ../src/utp_wrap.h:4,
                 from ../src/utp_wrap.cc:1:
/nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/deps/v8/include/v8.h:2477:47: note: declared here
   V8_DEPRECATED("Use maybe version", uint32_t Uint32Value() const);
                                               ^~~~~~~~~~~
/nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/deps/v8/include/v8config.h:324:3: note: in definition of macro 'V8_DEPRECATED'
   declarator __attribute__((deprecated(message)))
   ^~~~~~~~~~
../src/utp_wrap.cc: In static member function 'static Nan::NAN_METHOD_RETURN_TYPE UTPWrap::Connect(Nan::NAN_METHOD_ARGS_TYPE)':
../src/utp_wrap.cc:284:35: warning: 'uint32_t v8::Value::Uint32Value() const' is deprecated: Use maybe version [-Wdeprecated-declarations]
   int port = info[0]->Uint32Value();
                                   ^
In file included from /nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/deps/v8/include/v8.h:26,
                 from /nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/src/node.h:63,
                 from ../../../../nan/nan.h:54,
                 from ../src/utp_wrap.h:4,
                 from ../src/utp_wrap.cc:1:
/nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/deps/v8/include/v8.h:2477:47: note: declared here
   V8_DEPRECATED("Use maybe version", uint32_t Uint32Value() const);
                                               ^~~~~~~~~~~
/nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/deps/v8/include/v8config.h:324:3: note: in definition of macro 'V8_DEPRECATED'
   declarator __attribute__((deprecated(message)))
   ^~~~~~~~~~
../src/utp_wrap.cc:296:89: warning: 'v8::Local<v8::Object> v8::Value::ToObject() const' is deprecated: Use maybe version [-Wdeprecated-declarations]
   SocketWrap *socket_unwrap = Nan::ObjectWrap::Unwrap<SocketWrap>(socket_wrap->ToObject());
                                                                                         ^
In file included from /nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/src/node.h:63,
                 from ../../../../nan/nan.h:54,
                 from ../src/utp_wrap.h:4,
                 from ../src/utp_wrap.cc:1:
/nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/deps/v8/include/v8.h:10046:15: note: declared here
 Local<Object> Value::ToObject() const {
               ^~~~~
/nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/deps/v8/include/v8.h: In instantiation of 'void v8::PersistentBase<T>::SetWeak(P*, typename v8::WeakCallbackInfo<P>::Callback, v8::WeakCallbackType) [with P = node::ObjectWrap; T = v8::Object; typename v8::WeakCallbackInfo<P>::Callback = void (*)(const v8::WeakCallbackInfo<node::ObjectWrap>&)]':
/nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/src/node_object_wrap.h:84:78:   required from here
/nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/deps/v8/include/v8.h:9502:16: warning: cast between incompatible function types from 'v8::WeakCallbackInfo<node::ObjectWrap>::Callback' {aka 'void (*)(const v8::WeakCallbackInfo<node::ObjectWrap>&)'} to 'Callback' {aka 'void (*)(const v8::WeakCallbackInfo<void>&)'} [-Wcast-function-type]
                reinterpret_cast<Callback>(callback), type);
                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/deps/v8/include/v8.h: In instantiation of 'void v8::PersistentBase<T>::SetWeak(P*, typename v8::WeakCallbackInfo<P>::Callback, v8::WeakCallbackType) [with P = Nan::ObjectWrap; T = v8::Object; typename v8::WeakCallbackInfo<P>::Callback = void (*)(const v8::WeakCallbackInfo<Nan::ObjectWrap>&)]':
../../../../nan/nan_object_wrap.h:65:61:   required from here
/nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/deps/v8/include/v8.h:9502:16: warning: cast between incompatible function types from 'v8::WeakCallbackInfo<Nan::ObjectWrap>::Callback' {aka 'void (*)(const v8::WeakCallbackInfo<Nan::ObjectWrap>&)'} to 'Callback' {aka 'void (*)(const v8::WeakCallbackInfo<void>&)'} [-Wcast-function-type]
  CXX(target) Release/obj.target/utp/binding.o
In file included from ../binding.cc:1:
../../../../nan/nan.h: In function 'void Nan::AsyncQueueWorker(Nan::AsyncWorker*)':
../../../../nan/nan.h:2298:62: warning: cast between incompatible function types from 'void (*)(uv_work_t*)' {aka 'void (*)(uv_work_s*)'} to 'uv_after_work_cb' {aka 'void (*)(uv_work_s*, int)'} [-Wcast-function-type]
     , reinterpret_cast<uv_after_work_cb>(AsyncExecuteComplete)
                                                              ^
In file included from ../../../../nan/nan.h:54,
                 from ../binding.cc:1:
../binding.cc: At global scope:
/nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/src/node.h:573:43: warning: cast between incompatible function types from 'void (*)(Nan::ADDON_REGISTER_FUNCTION_ARGS_TYPE)' {aka 'void (*)(v8::Local<v8::Object>)'} to 'node::addon_register_func' {aka 'void (*)(v8::Local<v8::Object>, v8::Local<v8::Value>, void*)'} [-Wcast-function-type]
       (node::addon_register_func) (regfunc),                          \
                                           ^
/nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/src/node.h:607:3: note: in expansion of macro 'NODE_MODULE_X'
   NODE_MODULE_X(modname, regfunc, NULL, 0)  // NOLINT (readability/null_usage)
   ^~~~~~~~~~~~~
../binding.cc:15:1: note: in expansion of macro 'NODE_MODULE'
 NODE_MODULE(utp, InitAll)
 ^~~~~~~~~~~
In file included from /nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/src/node.h:63,
                 from ../../../../nan/nan.h:54,
                 from ../binding.cc:1:
/nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/deps/v8/include/v8.h: In instantiation of 'void v8::PersistentBase<T>::SetWeak(P*, typename v8::WeakCallbackInfo<P>::Callback, v8::WeakCallbackType) [with P = node::ObjectWrap; T = v8::Object; typename v8::WeakCallbackInfo<P>::Callback = void (*)(const v8::WeakCallbackInfo<node::ObjectWrap>&)]':
/nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/src/node_object_wrap.h:84:78:   required from here
/nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/deps/v8/include/v8.h:9502:16: warning: cast between incompatible function types from 'v8::WeakCallbackInfo<node::ObjectWrap>::Callback' {aka 'void (*)(const v8::WeakCallbackInfo<node::ObjectWrap>&)'} to 'Callback' {aka 'void (*)(const v8::WeakCallbackInfo<void>&)'} [-Wcast-function-type]
                reinterpret_cast<Callback>(callback), type);
                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/deps/v8/include/v8.h: In instantiation of 'void v8::PersistentBase<T>::SetWeak(P*, typename v8::WeakCallbackInfo<P>::Callback, v8::WeakCallbackType) [with P = Nan::ObjectWrap; T = v8::Object; typename v8::WeakCallbackInfo<P>::Callback = void (*)(const v8::WeakCallbackInfo<Nan::ObjectWrap>&)]':
../../../../nan/nan_object_wrap.h:65:61:   required from here
/nix/store/ayhbj9jfp2zy1flndbx11b6a7r4fcagf-node-sources/deps/v8/include/v8.h:9502:16: warning: cast between incompatible function types from 'v8::WeakCallbackInfo<Nan::ObjectWrap>::Callback' {aka 'void (*)(const v8::WeakCallbackInfo<Nan::ObjectWrap>&)'} to 'Callback' {aka 'void (*)(const v8::WeakCallbackInfo<void>&)'} [-Wcast-function-type]
  SOLINK_MODULE(target) Release/obj.target/utp.node
  COPY Release/utp.node
make: Leaving directory '/nix/store/f3z7yqigrvp7lzvqfrd5jpyrcydhnj87-node_dat-13.13.1/lib/node_modules/dat/node_modules/discovery-swarm/node_modules/utp-native/build'

> utp-native@2.1.5 install /nix/store/f3z7yqigrvp7lzvqfrd5jpyrcydhnj87-node_dat-13.13.1/lib/node_modules/dat/node_modules/utp-native
> node-gyp-build

make: Entering directory '/nix/store/f3z7yqigrvp7lzvqfrd5jpyrcydhnj87-node_dat-13.13.1/lib/node_modules/dat/node_modules/utp-native/build'
  CXX(target) Release/obj.target/libutp/deps/libutp/utp_internal.o
../deps/libutp/utp_internal.cpp: In function 'size_t utp_process_incoming(UTPSocket*, const byte*, size_t, bool)':
../deps/libutp/utp_internal.cpp:1974:34: warning: comparison of integer expressions of different signedness: 'int' and 'uint32' {aka 'unsigned int'} [-Wsign-compare]
   if (conn->mtu_probe_seq && seq == conn->mtu_probe_seq) {
                              ~~~~^~~~~~~~~~~~~~~~~~~~~~
  CXX(target) Release/obj.target/libutp/deps/libutp/utp_utils.o
  CXX(target) Release/obj.target/libutp/deps/libutp/utp_hash.o
  CXX(target) Release/obj.target/libutp/deps/libutp/utp_callbacks.o
  CXX(target) Release/obj.target/libutp/deps/libutp/utp_api.o
  CXX(target) Release/obj.target/libutp/deps/libutp/utp_packedsockaddr.o
  AR(target) Release/obj.target/deps/utp.a
  COPY Release/utp.a
  CXX(target) Release/obj.target/utp_native/binding.o
  SOLINK_MODULE(target) Release/obj.target/utp_native.node
  COPY Release/utp_native.node
make: Leaving directory '/nix/store/f3z7yqigrvp7lzvqfrd5jpyrcydhnj87-node_dat-13.13.1/lib/node_modules/dat/node_modules/utp-native/build'
...............] - : info lifecycle utp-native@2.1.5~install: utp-native@2.[0m
> fd-lock@1.0.2 install /nix/store/f3z7yqigrvp7lzvqfrd5jpyrcydhnj87-node_dat-13.13.1/lib/node_modules/dat/node_modules/fd-lock
> node-gyp-build


> sodium-native@2.4.6 install /nix/store/f3z7yqigrvp7lzvqfrd5jpyrcydhnj87-node_dat-13.13.1/lib/node_modules/dat/node_modules/sodium-native
> node-gyp-build "node preinstall.js" "node postinstall.js"

libtool is required, but wasn't found on this system
./configure: line 5: ./configure: No such file or directory
/nix/store/f3z7yqigrvp7lzvqfrd5jpyrcydhnj87-node_dat-13.13.1/lib/node_modules/dat/node_modules/sodium-native/preinstall.js:119
    if (err) throw err
             ^

Error: ./configure exited with 127
    at ChildProcess.<anonymous> (/nix/store/f3z7yqigrvp7lzvqfrd5jpyrcydhnj87-node_dat-13.13.1/lib/node_modules/dat/node_modules/sodium-native/preinstall.js:149:25)
    at ChildProcess.emit (events.js:198:13)
    at Process.ChildProcess._handle.onexit (internal/child_process.js:248:12)
npm ERR! code ELIFECYCLE
npm ERR! errno 1
npm ERR! sodium-native@2.4.6 install: `node-gyp-build "node preinstall.js" "node postinstall.js"`
npm ERR! Exit status 1
npm ERR!
npm ERR! Failed at the sodium-native@2.4.6 install script.
npm ERR! This is probably not a problem with npm. There is likely additional logging output above.

npm ERR! A complete log of this run can be found in:
npm ERR!     /build/.npm/_logs/2019-12-17T17_57_08_183Z-debug.log

builder for '/nix/store/cbw6487wqdc9jg44i51v0vkra70hjwvi-node_dat-13.13.1.drv' failed with exit code 1
error: build of '/nix/store/cbw6487wqdc9jg44i51v0vkra70hjwvi-node_dat-13.13.1.drv' failed
```
- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75832
base-commit: 96d73edaf33f4c9ee452f65504bfdfab9a653eaa
