From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SecurityTool runtime dependencies are bloated
Date: Sun, 01 Jul 2018 13:10:40 +0000
Message-ID: <42836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42836
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ du -shc $(nix-store -qR /nix/store/gsvjs6fp1hrpxady3hgb7d6c1264y1z8-SecurityTool-55115) | sort -h
8.0K    /nix/store/ccpqzf300x866z4cj1xgj4v44dmdxf2w-apple-lib-xpc
20K     /nix/store/dyzss257g5ydmljd3lqflf3v8ac40vhm-apple-framework-SecurityFoundation
36K     /nix/store/7qfhb3q0k6rylzhwkqj7f542ljh34zd7-apple-framework-ServiceManagement
36K     /nix/store/7zk8v4ag2xamfjdd7dh76qw018gvmigp-libsecurity_apple_file_dl-osx-10.7.5
44K     /nix/store/9pcby4j817gyzn6qwlzaski5jscdm8n1-apple-framework-NetFS             
44K     /nix/store/wr7m3k4y4529hh3v0zk50p272l7xdamd-apple-framework-IOSurface       
64K     /nix/store/c5hn7gswk2y0a393bn2zl9qdi3l01557-apple-framework-DiskArbitration
84K     /nix/store/9ikixdi518nwig4wmqanmjgjah820cxq-apple-framework-PCSC                 
84K     /nix/store/xl3gz1dklm1i1p51hxxfrrkvfdmcyaiq-bzip2-1.0.6.0.1
104K    /nix/store/w5dk598fv1k3i0pbfaw6aiiz70wk3nss-apple-framework-GSS   
104K    /nix/store/wa3pnw4vqid4dfdlklhib7x3kc950ii2-libsecurity_cdsa_utils-osx-10.7.5
108K    /nix/store/7z42iwq7wz1bkgadd0pxv0sdlr9xnbkg-zlib-1.2.11                
116K    /nix/store/ksqmn504qlcpjhmk7gkn2dz81j9lhc8p-apple-framework-CoreWLAN        
132K    /nix/store/ghbijgv793292q27wlzyc5c85bcxk4gn-apple-framework-ImageIO
172K    /nix/store/h96r9s652kmciikx3ian0dsigmgsxqrh-libsecurity_sd_cspdl-osx-10.7.5
176K    /nix/store/4zlnkncg2gbfszg3b8znajgivd1css5y-objc4-osx-10.11.6       
196K    /nix/store/wzjdl5myc8v86hxskwgz8511qpq2f3g5-libsecurity_pkcs12-osx-10.7.5
200K    /nix/store/gsvjs6fp1hrpxady3hgb7d6c1264y1z8-SecurityTool-55115        
204K    /nix/store/77i6mxqdh8w1sb0l4d6ldpm0h5y6ljbk-apple-framework-CFNetwork
216K    /nix/store/846g268gsmyv6hijr0wx7af765bbbcpd-apple-framework-CoreData       
224K    /nix/store/4jswa0iz84y3ain4vmjy4lsnahrj5haq-CommonCrypto-osx-10.11.6  
252K    /nix/store/hhwpvbgm1kxjpdhfl8nja3z67fijn2jg-libsecurity_mds-osx-10.7.5         
256K    /nix/store/vhx5b8yh9j7g35rpl341yiwf5fq3kbdj-libsecurity_apple_x509_cl-osx-10.7.5
264K    /nix/store/y299fcxg1snzy2w5p44jlj62mvjv1niq-libsecurity_apple_cspdl-osx-10.7.5
292K    /nix/store/lpsmac0zfdkz52jvj13psy69gk1kxg2k-readline-6.3p08
292K    /nix/store/rxgbb5fzilzj3khlhkg9dp0d7p9idszy-libsecurity_apple_x509_tp-osx-10.7.5
312K    /nix/store/gpl8l4p7758vx9pbglfv4gzc4f6iiias-libsecurity_filedb-osx-10.7.5
328K    /nix/store/qq7ayxqy68a3vyfjfr57yf9b3bg5qydw-apple-framework-Kerberos
364K    /nix/store/qjdhbcy5rg5pjjr5p1snj1sy4llhsi2x-apple-framework-OpenDirectory
384K    /nix/store/p1kys9wlsmkh56rsjc9ia6cd989q66mn-apple-framework-SystemConfiguration
392K    /nix/store/5xi0cc24lp264jbx2hy1jxmz655ary08-libsecurity_cdsa_plugin-osx-10.7.5
392K    /nix/store/9kg506g9z1qbp9bncqfm1xjycmfpm4ax-apple-framework-CoreText
416K    /nix/store/fp7r9w89qcsiy8acs9hfxa0wpq3ccix5-apple-framework-CoreGraphics
420K    /nix/store/7fdln6mpyfi83xrmp811387l9189rynx-gdbm-1.14      
460K    /nix/store/b3dfa0sdw0hkwwca0sw9nl2g16alx10r-libsecurity_asn1-osx-10.7.5
468K    /nix/store/5bqdkk0gmi4lgfbnafxrn29v362pjy6p-libsecurityd-osx-10.7.5
488K    /nix/store/51794z42zsqyzqz226p6jr9c5b4aws0i-apple-framework-CoreAudio
504K    /nix/store/yjx9la0zx983r4874b2652y4jskwrynq-libsecurity_cdsa_client-osx-10.7.5
532K    /nix/store/s56axdis6wdjh7rfizqsvr90xc06kk2x-libsecurity_apple_csp-osx-10.7.5
596K    /nix/store/4y1jzi4nshc867h1v3gabcvs0blkaksw-apple-framework-IOBluetooth
616K    /nix/store/3902ar9ma7smrkxk11fmwv7wf0vvb2ac-libsecurity_cdsa_utilities-osx-10.7.5
652K    /nix/store/7zjx4v5pa8zr2qqb9fhr11fsibnv9fk2-gmp-6.1.2
672K    /nix/store/cwivd1dzj1qs9vi4hrbzjc6bqimm9qld-CF-osx-10.10.5-private
696K    /nix/store/gh9wn9f8yyycqc6hmyfy2ibghv7025mb-libc++abi-5.0.2
852K    /nix/store/3pvhj68p90drq05qsxlwjwl3m5l0wb3b-libsecurity_cssm-osx-10.7.5
868K    /nix/store/mql2vlcwd0v8g147y5z9pk287z27gz8z-libsecurity_utilities-osx-10.7.5
1.1M    /nix/store/rjglqbbmg27dwwyyqsnn62jcz6qwxkli-bash-4.4-p12
1.2M    /nix/store/dyswbnrnnw9gbp27zx1fq6dq7mbbr8w2-configd-osx-10.8.5
1.3M    /nix/store/l640nhvqzasdz649x6c8mz53wyg5z6m2-apple-framework-Security
1.3M    /nix/store/l7w3w3gz7v34ndxngy098cjdabyf56hx-Security-osx-10.9.5
1.4M    /nix/store/gxchi77svi5yiqhfcskgw6b201jmy9ad-apple-framework-Foundation
1.5M    /nix/store/s8cnpl3kfmkfjp9p44w3mnxa1d14rsa3-sqlite-3.22.0
2.0M    /nix/store/hiqqnqqgaklchsncrx9rhf5c8f550fg3-libsecurity_keychain-osx-10.7.5
2.0M    /nix/store/r022g4mqihw7szvvn6schrgmak5mx4cb-apple-framework-Accelerate
2.1M    /nix/store/5jf7l7g8256gprb911sh22p55adq71ld-apple-framework-ApplicationServices
2.1M    /nix/store/zrq8x931a6pvjj2w816y6bab45wanq39-coreutils-8.29
2.5M    /nix/store/wv04hpqqfvr23m6f2kksv7ad5kaj69r3-CF-osx-10.10.5
2.5M    /nix/store/z9imly1f3lwc90irij4gx9j9b1nn43ij-CF-osx-10.10.5
2.6M    /nix/store/25ryh3iw5lrp396ijh404hy9c276sy3y-IOKit-osx-10.11.6
2.6M    /nix/store/m2q93d6mxfmlrgandgnfyipfd3fr3cr2-apple-framework-IOKit
3.5M    /nix/store/ikmhr8sglkmx25vkawbdblaxpw47520x-openssl-1.0.2o
3.7M    /nix/store/835c3lcjy8cwk62yhxknnd87mqbhpzs4-apple-framework-CoreServices
6.9M    /nix/store/kmhxqmrkxcj3f2pvycv5yjz1zhynxz6y-libc++-5.0.2
9.4M    /nix/store/x38ln6gxa3myclbcw8a2mcg140s3mmmn-Libsystem-osx-10.11.6
12M     /nix/store/pch6ifcnzflbchksv67275shkp2j95qx-ncurses-6.0-20171125
31M     /nix/store/blawd9czgsl7bxb4i63z9rw0bmfxn073-ICU-osx-10.10.5
31M     /nix/store/x17m259z4cac95y0py8s4y78b6s95iii-ICU-osx-10.10.5
53M     /nix/store/12r38kqsdlgn9h1k49l43hzhjgrnkaxx-python-2.7.15
167M    /nix/store/a75h1bpv686dachi1wg5rcrcvc5rvk9y-MacOS_SDK-10.10
355M    total
```

Possible fixes:
- python is completely unneeded for SDK (remove examples folder)
- SDK shouldn't be needed at runtime
- `darwin.CF and stdenv.__bootPackages.darwin.CF` are both in closure

That should get the closure down to ~100MB.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42836
