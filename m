From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SecurityTool runtime dependencies are bloated
Date: Wed, 04 Jul 2018 17:29:49 +0000
Message-ID: <42836.c402531358@nixpkgs.nixlore.dev>
In-Reply-To: <42836@nixpkgs.nixlore.dev>
References: <42836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42836#issuecomment-402531358
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After your changes:

```
$ du -shc $(nix-store -qR /nix/store/783lnhrzyjsrlv8d26h7idf1b1c8nlgy-SecurityTool-55115) | sort -h                                                                                                                        [28/1739]
8.0K    /nix/store/r21ja792pwmfxh3i6nkg1yx1m1b4y0rx-apple-lib-xpc                                                                                                                                                                   
20K     /nix/store/qw5kny2j2g0jvbddl4bbbm0nd9zxakd3-apple-framework-SecurityFoundation
36K     /nix/store/fdk5m3k81aqm5sx12qf21v6na8r8a5rh-apple-framework-ServiceManagement
36K     /nix/store/wp52gf47prr5nc5y4v9j14nkkqhkq7sq-libsecurity_apple_file_dl-osx-10.7.5
44K     /nix/store/1411rzq36g5ghyrcvwad50kprirv5sx6-apple-framework-IOSurface
44K     /nix/store/wh757q0c485y7piv669z5aymbh54xldr-apple-framework-NetFS     
64K     /nix/store/l1s6c89f04vd8k6lpki80zcdy845l44r-apple-framework-DiskArbitration
84K     /nix/store/0744amzpscp8bnffjkkmz9w1mi6w5n3w-apple-framework-PCSC
84K     /nix/store/89ccrw21lr8ydp9slmyga5ysry4z6f80-bzip2-1.0.6.0.1           
104K    /nix/store/af16rpghdas7ib7a38l0b5vp0qcxk3dy-libsecurity_cdsa_utils-osx-10.7.5
104K    /nix/store/yx0z68jynf30jhifxl2n0a9xii1zpg4m-apple-framework-GSS                
108K    /nix/store/agy0w725fmp7b6z69i2sfjml2zp6z5zx-zlib-1.2.11   
116K    /nix/store/0jjqjgbf2cypx39qff671kafpf9br0kw-apple-framework-CoreWLAN
132K    /nix/store/yhryj6npjaacinl3jhqgh67fjhms2q0c-apple-framework-ImageIO
172K    /nix/store/d61277a993y60fwdz0vcr66my5jnq99b-libsecurity_sd_cspdl-osx-10.7.5
176K    /nix/store/y703lj0n1k5iyc6y7sk664zlarj06m4n-objc4-osx-10.11.6
196K    /nix/store/zcmv570h18nvcawmnj0572svzb4gwy2g-libsecurity_pkcs12-osx-10.7.5
200K    /nix/store/783lnhrzyjsrlv8d26h7idf1b1c8nlgy-SecurityTool-55115          
204K    /nix/store/vvpm0b23ask9vkxakrls8v6gqmym9imw-apple-framework-CFNetwork
216K    /nix/store/gfvh3pcwfffldr1k59kirzlxvybarp09-apple-framework-CoreData
224K    /nix/store/8qcqrlsqb6lcdqz9a52j5n0y3c341m54-CommonCrypto-osx-10.11.6
252K    /nix/store/jbrq7dg5wv0h7ffzx6a4xh12bblsa8w1-libsecurity_mds-osx-10.7.5
256K    /nix/store/4rj8prb4pa852d14qr9lcy6zjwykiivv-libsecurity_apple_x509_cl-osx-10.7.5
264K    /nix/store/3jld5q7f0pwjj6fn6qpzfajk1sqhz2xf-libsecurity_apple_cspdl-osx-10.7.5
292K    /nix/store/h29q9rs6gdqblf1gkj0k1x0701gbpjia-readline-6.3p08
296K    /nix/store/0ky44r9kipdnvlhz6llgm3g4s5w2qfhg-libsecurity_apple_x509_tp-osx-10.7.5
312K    /nix/store/hf0bni13v2a8yi0v6gvqkssgpv5m2m84-libsecurity_filedb-osx-10.7.5
328K    /nix/store/kqf9hk3c4liwxpd22gpnilmw2wwmpij2-apple-framework-Kerberos
364K    /nix/store/lv0rlbymj78b92m7syhb4da87k98v7np-apple-framework-OpenDirectory
384K    /nix/store/a5phqs4d1cqfavy9kf9ww5dx81g3fqlk-apple-framework-SystemConfiguration
392K    /nix/store/0s2cviyb0gbg0waddabz12r29w2z9vgi-apple-framework-CoreText
392K    /nix/store/fyqniwyxs9llrrw4c102d38qj64b9gbp-libsecurity_cdsa_plugin-osx-10.7.5
416K    /nix/store/d24am1bnhsi477qfpgqjw2g4cgq9ifby-apple-framework-CoreGraphics
420K    /nix/store/00z6mf4zyyni49vlgzfgg2v1gcapd371-gdbm-1.14.1
460K    /nix/store/0zdh2yjm4xybh6gd4b2w201vpvdm7cdd-libsecurity_asn1-osx-10.7.5
468K    /nix/store/w0raw2jkc5pyh3qafi9igalk6q8dc4gv-libsecurityd-osx-10.7.5
488K    /nix/store/wsylm2y7a0wpxf44a18xxw72pk1b7s28-apple-framework-CoreAudio
504K    /nix/store/gi6jynknmcq98pfbry4myz6n4daz6lcy-libsecurity_cdsa_client-osx-10.7.5
532K    /nix/store/g60drhmwvhd6bdwx4i7fkx4d7swxnzqh-libsecurity_apple_csp-osx-10.7.5
576K    /nix/store/71shr5idq68zl3g93rds6k4aalvsr2jd-sqlite-3.24.0-dev
596K    /nix/store/wf5yvbz76035v94qlp7y1h8vj7n1nxcy-apple-framework-IOBluetooth
616K    /nix/store/qxmjn0apsjwx5cyi9rhjpi8gw2fmjf1g-libsecurity_cdsa_utilities-osx-10.7.5
652K    /nix/store/b8a8nw7h9da0vky8n215mn9yg45dyznf-gmp-6.1.2
672K    /nix/store/cizxaxn5il5asda96favpqbwyixg8m3i-CF-osx-10.10.5-private
676K    /nix/store/610adibjkd5h07niii5q0si6kc6cgca1-libc++abi-5.0.2
852K    /nix/store/pn5ac371iah9d0vks3nkj5x73al5dn6h-libsecurity_cssm-osx-10.7.5
872K    /nix/store/y5rsdizrv7x4yhxb95g9larh6vrmz6iz-libsecurity_utilities-osx-10.7.5
1.1M    /nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23            
1.2M    /nix/store/ifq5nj04cxqmaj8ibivzlb25d7r5f0mh-configd-osx-10.8.5      
1.3M    /nix/store/53fj1la4jrrvgbmfl2k425vsphfz7yx3-apple-framework-Security  
1.3M    /nix/store/sm6j5a4mi088nhqc4bpkpk4xf6zvbhv2-Security-osx-10.9.5                 
1.4M    /nix/store/9pv7cvisrizjrr23fl6pkjaq19c1n08b-apple-framework-Foundation        
1.5M    /nix/store/9ffsbsinv44hrjqm7fv0hsqk8xdnw4r3-sqlite-3.24.0  
1.7M    /nix/store/1psyjrqgbr8x7yw44g6swkyfif4619mr-sqlite-3.24.0-bin                   
2.0M    /nix/store/7pp1s6wr06axfj4n9iyb94mh2x04zibh-apple-framework-Accelerate   
2.0M    /nix/store/rwlxz28q0khj5n73byskxi294g1qikav-libsecurity_keychain-osx-10.7.5
2.1M    /nix/store/0csjf2gf0a4ansmza4zfl0k70iwlk7zy-apple-framework-ApplicationServices
2.1M    /nix/store/5q51r2d0xzs4hi8rb661drpf83mhm4b4-coreutils-8.29                     
2.5M    /nix/store/9ysqjk1k7xndmwqfpa1wx36dz1r8wcmk-CF-osx-10.10.5          
2.5M    /nix/store/shgpngxlby2rw80wbacswld028b61cj7-CF-osx-10.10.5                    
2.6M    /nix/store/h60igh5izg1nsjmdv2yr9blh5nkw5cxp-apple-framework-IOKit       
2.6M    /nix/store/nfk8a843r2pdmrihjvp0yywyga8kzjnv-IOKit-osx-10.11.6
3.5M    /nix/store/ic7i4kwbf0n6sjw6z4507583x0vibn0x-openssl-1.0.2o             
3.7M    /nix/store/70j81hv6v60rqpxkipncyqjgrbny9bil-apple-framework-CoreServices
6.9M    /nix/store/cssxc3nfsvn3a88dsdjx0wr8wq61xv4v-libc++-5.0.2             
7.0M    /nix/store/jbyw4dxqz18prxkmw5yq9gdykjqdiqp8-ICU-osx-10.10.5                   
9.4M    /nix/store/q819d3vjz7vswpvkrfa9gck3ys8rmvcj-Libsystem-osx-10.11.6           
12M     /nix/store/3mrldk4v82yjzh2ycnx8wnycpqmahar8-ncurses-6.1      
26M     /nix/store/h0jyc5j1vghljcy41rph95nfa19vv9km-MacOS_SDK-10.10-dev        
54M     /nix/store/hf17kbsbf43s040i0yyb8d1dizfjnb4s-python-2.7.15                        
74M     /nix/store/kmfa1i8rim3big8br77jcn3lfzf8b18w-MacOS_SDK-10.10
235M    total                                                           
```

We could get down to 107MB if we get rid of MacOS_SDK.
