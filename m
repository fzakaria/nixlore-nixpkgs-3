From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: statically linked GHC libraries on darwin still depend on haskell libraries
Date: Mon, 02 Jan 2017 18:37:50 +0000
Message-ID: <21200.c270006630@nixpkgs.nixlore.dev>
In-Reply-To: <21200@nixpkgs.nixlore.dev>
References: <21200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21200#issuecomment-270006630
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did some research and clang has different ways of stripping dead code:

```
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ac48186d58..faf7227df9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4965,7 +4965,8 @@ in

   cabal-install = haskell.lib.disableSharedExecutables haskellPackages.cabal-install;

-  stack = haskell.lib.overrideCabal haskellPackages.stack (drv: {
+  stack = haskell.lib.overrideCabal haskell.packages.ghc802.stack (drv: {
+    configureFlags = (drv.configureFlags or []) ++ ["--ghc-option=-optl=-dead_strip"];
     enableSharedExecutables = false;
     isLibrary = false;
     doHaddock = false;
```

results into:

```
$ du -shc $(nix-store -qR /nix/store/djcqgdxcgdgnmavfl6nj4ajf71qciqr1-stack-1.3.2)
9.1M    /nix/store/fv1bdv2jxvzhd2k49hlvdnl7cfy1pcxf-Libsystem-osx-10.11.6
720K    /nix/store/86gcwgh050vyw09qllcf0zj26wy99h54-bash-4.3-p46
149M    /nix/store/5hhh1jfrmgl4rn2jngz6r7fi8qxxa1l5-MacOS_SDK-10.9
4.0K    /nix/store/6zw35r9i711rfwrgb4njcgkgp2i4fi38-apple-lib-xpc
728K    /nix/store/zajqc7n5zab4p45vi28nim29aa93piwm-libc++abi-3.7.1
4.7M    /nix/store/1ngsnx8kljrd7hv8n7hhd0jhpvf372r9-libc++-3.7.1
30M     /nix/store/rvl82bvj906av3x7hc4qf512v1yxgiqv-icu4c-57.1
2.5M    /nix/store/z88y3w9vfy90zk5qdbqrlkf91sr4fkcd-CF-osx-10.9.5
2.5M    /nix/store/mjhhp17a0r41y047k0baxh1vh1rgdl7j-apple-framework-IOKit
40K     /nix/store/f1ca8wp9c3rfrcpjjlwll3qcz8im9vyh-apple-framework-IOSurface
704K    /nix/store/rhvycdmy6dpx35ykdg8c9s2h33x3c4x8-apple-framework-IOBluetooth
16K     /nix/store/2r5ka9hfjn3vrp1mjncvhpsiihiw7r3w-apple-framework-SecurityFoundation
92K     /nix/store/vvivbb6wsgw17bdp0jrwqgi9axh04xnx-apple-framework-CoreWLAN
1.5M    /nix/store/mqjn93jawm82y10mr0jry68vavsvl2zc-apple-framework-Accelerate
1.3M    /nix/store/2bpi30nzglvnanf3yxshp2jhvnfrfqqi-apple-framework-Security
380K    /nix/store/qa3x8lzvc32day837wj4nqxk76wrhlyb-apple-framework-SystemConfiguration
416K    /nix/store/j1j7yv1pfaqdx1qpym5y3dmmvgx2xpb2-apple-framework-CoreGraphics
124K    /nix/store/1gaiwkkfsqdy449ka7svz41haa4lsv13-apple-framework-ImageIO
196K    /nix/store/3ldkk82pnakw3v58fpmvxnk6xbm2sdgw-libsecurity_pkcs12-osx-10.7.5
204K    /nix/store/539gbh93kbwryj9cqlwq75qh28if7gmz-apple-framework-CoreData
80K     /nix/store/3qj4db757f9sbrgrsh5c6z236fglpdq0-apple-framework-PCSC
256K    /nix/store/7bl50dxd6wa0sm85d38digcldg5nq8ah-libsecurity_apple_x509_cl-osx-10.7.5
490M    /nix/store/y54hjrfwmn6f2zc4fkvqvb8gbspalq1x-OSXPrivateSDK-f4d52b60e86b496abfaffa119a7d299562d99783-src
860K    /nix/store/a1y0092sxs2rp2shxn400bby5f91wni9-libsecurity_utilities-osx-10.7.5
612K    /nix/store/kj1rnxww2sl5pj96h9w448lf0nhaxa1p-libsecurity_cdsa_utilities-osx-10.7.5
464K    /nix/store/84x0g1dc4faqk9dp0dk72948rgngfwxp-libsecurityd-osx-10.7.5
248K    /nix/store/8b94p16kn07h1pwy9fk08qjrqq0jjpkx-libsecurity_mds-osx-10.7.5
100K    /nix/store/8dphhdcnf1gg5qnjhk5c7qz1cnfa2vpd-libsecurity_cdsa_utils-osx-10.7.5
324K    /nix/store/a8mddg7csz8xjr2ixlv7lv8zda1nyh9v-apple-framework-Kerberos
500K    /nix/store/fmfa3g3c64iak7w780i669602h6y0k32-libsecurity_cdsa_client-osx-10.7.5
404K    /nix/store/m73rxkn8kxf8xzcsgh50qca717lhiwzc-libsecurity_cdsa_plugin-osx-10.7.5
268K    /nix/store/ckvp8mbxmiskqhmqsqg93dfyf9fszsdq-libsecurity_apple_cspdl-osx-10.7.5
528K    /nix/store/f159slgh2f6x4z7m1wzkrxz32sb1z0jh-libsecurity_apple_csp-osx-10.7.5
176K    /nix/store/9pp2pz51kd2mrrkv4f6k3f4j0lsc9g2c-objc4-osx-10.11.6
60K     /nix/store/5z6454hs2yhvx8sqg4fq3yfinhsdw6b4-apple-framework-DiskArbitration
480K    /nix/store/bnxy413gki5jp85h4xdqmpjihgbykqgs-apple-framework-CoreAudio
28K     /nix/store/djzja14djy32x0q9szdrdr9i3dc11aai-apple-framework-ServiceManagement
40K     /nix/store/i26mxkx48inxhy379lj0bclcvbd27d5d-apple-framework-NetFS
240K    /nix/store/km7vyi3j26wjwn93jwaln2lss647lw0j-apple-framework-CFNetwork
292K    /nix/store/m0xw096862n5alflp3h46qgkgvva1acw-apple-framework-OpenDirectory
3.6M    /nix/store/53j0y0nv9kaw3wrr9gp8agvnx2rl7f7z-apple-framework-CoreServices
368K    /nix/store/j5608s54vhqznhgdirbmw7anbg9ypi00-CF-osx-10.9.5-private
372K    /nix/store/6hbimrhrsp019b710kqxc6blw18qnqyj-apple-framework-CoreText
2.1M    /nix/store/smncyigx1ml4g713lmkijw6j2mxqrr7w-apple-framework-ApplicationServices
1.3M    /nix/store/fyvwq8qpxkw8bngq1b78zd1i4dkfq26f-apple-framework-Foundation
304K    /nix/store/ibsgflm5xl35bmv89lj8ywj1q0bfhy4h-libsecurity_filedb-osx-10.7.5
36K     /nix/store/iij69b2qq2im9mvg4nfvl3c8n1r08jz1-libsecurity_apple_file_dl-osx-10.7.5
172K    /nix/store/p37mdz9g2f7jl2pnialr7fd5h6gg2267-libsecurity_sd_cspdl-osx-10.7.5
100K    /nix/store/p81z4nvbfvgawffz6cfv1fa8p2snkagw-apple-framework-GSS
852K    /nix/store/v1srcs3lgzr7hmn5s46p77q4ry5lhnm4-libsecurity_cssm-osx-10.7.5
2.0M    /nix/store/vzqlq4v9wz53g1naa8w8f3fd4rlr4hj6-libsecurity_keychain-osx-10.7.5
292K    /nix/store/x596kpg8awg7azcmxzkdp81m9sgksrn1-libsecurity_apple_x509_tp-osx-10.7.5
464K    /nix/store/xgvkcmhc0z6gqxz1c7i35rlx6s7d8h1g-libsecurity_asn1-osx-10.7.5
196K    /nix/store/1qa2x0l65l9byijva6s28zmar4qwalrq-SecurityTool-55115
644K    /nix/store/cjvzla6gqw5rjrnh1pl18kax78864ic1-gmp-6.1.1
196K    /nix/store/jjqb4ql67gfdp0k404cwii1l7r4wz2yf-libyaml-0.1.7
100K    /nix/store/l5yvr296hdx8bv4ny38rb7w677nc4mjv-zlib-1.2.8
1.1M    /nix/store/lxb2z1zdz9rd5bs8p255xaipyfrzqlw6-libiconv-osx-10.11.6
63M     /nix/store/djcqgdxcgdgnmavfl6nj4ajf71qciqr1-stack-1.3.2
775M    total
```

@copumpkin do we really need following at runtime?

```
490M    /nix/store/y54hjrfwmn6f2zc4fkvqvb8gbspalq1x-OSXPrivateSDK-f4d52b60e86b496abfaffa119a7d299562d99783-src
```
