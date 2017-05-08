From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: compiling with ghcjsHEAD produces huge amount of files.
Date: Mon, 08 May 2017 19:33:47 +0000
Message-ID: <25595.c299967689@nixpkgs.nixlore.dev>
In-Reply-To: <25595@nixpkgs.nixlore.dev>
References: <25595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25595#issuecomment-299967689
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a lot of symlinking going on for sure 😃:

```
$ find /nix/store -maxdepth 1 -name "*-ghcjs-0.2.020170323-*"  -type d | wc -l 
76
$ for p in $(find /nix/store -maxdepth 1 -name "*-ghcjs-0.2.020170323-*"  -type d ); do find $p -type l | wc -l; done
19503             
19451
18873
19253
19024
20485
19876
18909
19064
19075
20808
18790
7641
22021
18916
20065
19095
19320
19430
20993
20417
19289
19734
18896
19103
20346
20414
18703
18813
18933
24347
20048
19804
18881
20233
19941
19703
19359
19502
19512
19230
19214
20556
18961
20229
25793
18876
18810
18853
19633
19204
18936
20444
18976
20719
19197
19134
19154
26621
19305
20597
19653
19120
19049
19557
20131
19620
19339
20074
19089
21442
20064
20402
19168
19246
19997
```

So I've got 76 `/nix/store/*-ghcjs-*-with-packages` folders, each one containing ~ 20000 symlinks for a total of ~ 1500000. And there are ~ 190000 folders accounting for the rest of the inode usage.
Naively not knowing much about haskell packaging I would think I would end up with a single folder containing all my deps but it seems as most dependencies get their own copy of ghcjs for some reason.

---

PS. I trimmed down my dependencies a bit to try and reduce the number of files so the numbers above will be slightly different from what I originally reported but still on the same order of magnitude :-(
