From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SecurityTool runtime dependencies are bloated
Date: Wed, 04 Jul 2018 17:36:18 +0000
Message-ID: <42836.c402532250@nixpkgs.nixlore.dev>
In-Reply-To: <42836@nixpkgs.nixlore.dev>
References: <42836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42836#issuecomment-402532250
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be a different hash. The latest is ```/nix/store/5lg3k82jppyj6f3g9g7kw7fafdcjgn93-SecurityTool-55115``` which gives:

```
$ du -sch $(nix-store -qR /nix/store/5lg3k82jppyj6f3g9g7kw7fafdcjgn93-SecurityTool-55115) | sort -h
12K	/nix/store/qw5kny2j2g0jvbddl4bbbm0nd9zxakd3-apple-framework-SecurityFoundation
24K	/nix/store/1xgnfshvlqdz62hp7rgpivlnl1bvz1di-libsecurity_apple_file_dl-osx-10.7.5
28K	/nix/store/fdk5m3k81aqm5sx12qf21v6na8r8a5rh-apple-framework-ServiceManagement
36K	/nix/store/dkrrb3f0am38g5n7lp01ymb5410wipbh-apple-framework-IOSurface
36K	/nix/store/wh757q0c485y7piv669z5aymbh54xldr-apple-framework-NetFS
56K	/nix/store/4nzhnqmn6zv354rc5z291jycazg4d5v6-libsecurity_cdsa_utils-osx-10.7.5
56K	/nix/store/l1s6c89f04vd8k6lpki80zcdy845l44r-apple-framework-DiskArbitration
64K	/nix/store/yd9k5m05lkd2afaryzwv2ks7b3qa1zxp-libsecurity_asn1-osx-10.7.5
76K	/nix/store/0744amzpscp8bnffjkkmz9w1mi6w5n3w-apple-framework-PCSC
96K	/nix/store/yx0z68jynf30jhifxl2n0a9xii1zpg4m-apple-framework-GSS
108K	/nix/store/0jjqjgbf2cypx39qff671kafpf9br0kw-apple-framework-CoreWLAN
108K	/nix/store/g63ks4kwcfv7a6zifllfm7jxc4h3k9h1-libsecurity_pkcs12-osx-10.7.5
120K	/nix/store/5srh90q75p2cpz4kn0iqvvkn97aymnfy-libsecurity_sd_cspdl-osx-10.7.5
124K	/nix/store/fwm6z5shjyyjw8r17lm56wjrrq5w0vy8-apple-framework-ImageIO
164K	/nix/store/271nj6p62lzra3y62jhf2ckpakyvspax-libsecurity_mds-osx-10.7.5
164K	/nix/store/lg5x2cmx0d8ksyvqsj1mfvriss5ixn6b-apple-lib-xpc
168K	/nix/store/r7jhp44pn1kpl6c3hc2vq3490c0fslnj-libsecurity_apple_x509_cl-osx-10.7.5
172K	/nix/store/y703lj0n1k5iyc6y7sk664zlarj06m4n-objc4-osx-10.11.6
188K	/nix/store/56q2hcxssyx2i19r3s8kidimm0hgf03j-libsecurity_apple_x509_tp-osx-10.7.5
196K	/nix/store/dhnmvrnmbyd6pdfr9ap0dijp7n2nfxwg-libsecurity_cdsa_plugin-osx-10.7.5
196K	/nix/store/vvpm0b23ask9vkxakrls8v6gqmym9imw-apple-framework-CFNetwork
200K	/nix/store/5lg3k82jppyj6f3g9g7kw7fafdcjgn93-SecurityTool-55115
200K	/nix/store/xwcgfzl940ga6fgvmpb2qavs49h9in8w-libsecurity_apple_cspdl-osx-10.7.5
208K	/nix/store/gfvh3pcwfffldr1k59kirzlxvybarp09-apple-framework-CoreData
216K	/nix/store/pnlldc1lw2qk1cmqqi3ma681gkcnrrls-libsecurity_filedb-osx-10.7.5
228K	/nix/store/1y7r09cgdz14mvw876ww509jh18dzsig-libsecurityd-osx-10.7.5
232K	/nix/store/p57pfqrxmn1s63917dg8mkb0a6ipc1dh-libsecurity_apple_csp-osx-10.7.5
276K	/nix/store/q5bzba2gd1jw1mzkgcqd2m1sys74gin2-libsecurity_cdsa_utilities-osx-10.7.5
288K	/nix/store/isgvf0b6q7481cm83v7a9k8m21n8xviq-libsecurity_cssm-osx-10.7.5
320K	/nix/store/kqf9hk3c4liwxpd22gpnilmw2wwmpij2-apple-framework-Kerberos
344K	/nix/store/bg0cvny1alqgmc3ax6ay8yfmjwc53nip-libsecurity_cdsa_client-osx-10.7.5
348K	/nix/store/lv0rlbymj78b92m7syhb4da87k98v7np-apple-framework-OpenDirectory
376K	/nix/store/a5phqs4d1cqfavy9kf9ww5dx81g3fqlk-apple-framework-SystemConfiguration
380K	/nix/store/vb4jmwm48lgzaphirshiajp1z2ydwgjd-libsecurity_utilities-osx-10.7.5
384K	/nix/store/244w79dkahfxsyffynn5ra54mks65rqq-apple-framework-CoreText
408K	/nix/store/sdfgxiysc7kn37vjnpdc4azq0gf73ai6-apple-framework-CoreGraphics
480K	/nix/store/wsylm2y7a0wpxf44a18xxw72pk1b7s28-apple-framework-CoreAudio
588K	/nix/store/wf5yvbz76035v94qlp7y1h8vj7n1nxcy-apple-framework-IOBluetooth
596K	/nix/store/cizxaxn5il5asda96favpqbwyixg8m3i-CF-osx-10.10.5-private
668K	/nix/store/610adibjkd5h07niii5q0si6kc6cgca1-libc++abi-5.0.2
1.1M	/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23
1.1M	/nix/store/x5a17r96a4jxng5a5rvlr3vlzrkflcaq-libsecurity_keychain-osx-10.7.5
1.3M	/nix/store/53fj1la4jrrvgbmfl2k425vsphfz7yx3-apple-framework-Security
1.4M	/nix/store/9lxjsdy9rvx2ldrrycd28mrxzlr5gpk8-apple-framework-Foundation
2.0M	/nix/store/7pp1s6wr06axfj4n9iyb94mh2x04zibh-apple-framework-Accelerate
2.0M	/nix/store/j8m6hiwbj82v477qayl4d51a9g4yb5cf-apple-framework-ApplicationServices
2.5M	/nix/store/9ysqjk1k7xndmwqfpa1wx36dz1r8wcmk-CF-osx-10.10.5
2.5M	/nix/store/shgpngxlby2rw80wbacswld028b61cj7-CF-osx-10.10.5
2.6M	/nix/store/h60igh5izg1nsjmdv2yr9blh5nkw5cxp-apple-framework-IOKit
3.6M	/nix/store/70j81hv6v60rqpxkipncyqjgrbny9bil-apple-framework-CoreServices
6.9M	/nix/store/cssxc3nfsvn3a88dsdjx0wr8wq61xv4v-libc++-5.0.2
7.0M	/nix/store/jbyw4dxqz18prxkmw5yq9gdykjqdiqp8-ICU-osx-10.10.5
9.3M	/nix/store/q819d3vjz7vswpvkrfa9gck3ys8rmvcj-Libsystem-osx-10.11.6
52M	total
```

It might be 907d7518d8d86a81fd2f7c6b85343c29ce6acde4  or d568d5016ac7bdf060e4ee255abe7f58937d2525 that also fixed this.
