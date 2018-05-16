From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: proposal/idea: setup-hook that scans for "unexpected" NT_GNU_ABI_TAG values
Date: Wed, 16 May 2018 17:50:31 +0000
Message-ID: <40578.c389607838@nixpkgs.nixlore.dev>
In-Reply-To: <40578@nixpkgs.nixlore.dev>
References: <40578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40578#issuecomment-389607838
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay so I was curious and did the dumb-and-simple thing of scanning my entire `/nix/store` looking for ELF files with NT_GNU_ABI_TAG present.  This is from my laptop so likely includes all sorts of random things one might not normally find, but I thought it would be interesting anyway.

Here's a summary of what I found:

```console
$ wc -l check.log
47123 check.log
$ cut -d, -f1 check.log|sort|uniq -c
     16 2.2.5
     32 2.3.99
     49 2.4.0
     67 2.6.15
      1 2.6.16
     38 2.6.18
    125 2.6.24
     75 2.6.26
  44952 2.6.32
     52 2.6.8
      5 2.6.9
      8 3.17.0
   1702 3.2.0
      1 3.7.0
```

(`check.log` is actually CSV-esque with lines of the form "version,path")

Random note: be careful to only check Linux ABI versions, I had a few freebsd binaries around for ... unknown reasons.  :grin:

Happily the random 3.7.0 entry is available on the NixOS cache, in case anyone wants to investigate it haha:

```console
$ nix path-info /nix/store/wjfi595y4gwxglzyvsmx206gqc5dv1wi-expand-response-params/bin/expand-response-params --store https://cache.nixos.org --json|jq 
[
  {
    "path": "/nix/store/wjfi595y4gwxglzyvsmx206gqc5dv1wi-expand-response-params",
    "narHash": "sha256:119ld922v8c3y0fs1abjcjs5jx0piyq8lmngr3grvclqrj9xw5x0",
    "narSize": 14040,
    "references": [
      "/nix/store/6aqa4qjkx4q1zxinkrp14r2k1k13ph8p-glibc-2.26-131"
    ],
    "deriver": "/nix/store/vp1d1x0lfwwpawdck8ddniyslpx1wk85-expand-response-params.drv",
    "signatures": [
      "cache.nixos.org-1:larzFlBeuhCe9jJKIQTjHGkLOSLiy76UqaUZeYvObS4KUFjCVt7EP2CTWP2RQEfjrt6cjhu3w63iPi31S/9qBg=="
    ],
    "url": "nar/0bl97pfv1nm6wygc1f4mfrfljiyk21n1fjgpw3230j2ri1vkr2wq.nar.xz",
    "downloadHash": "sha256:0bl97pfv1nm6wygc1f4mfrfljiyk21n1fjgpw3230j2ri1vkr2wq",
    "downloadSize": 3092
  }
]
$ file /nix/store/wjfi595y4gwxglzyvsmx206gqc5dv1wi-expand-response-params/bin/expand-response-params
/nix/store/wjfi595y4gwxglzyvsmx206gqc5dv1wi-expand-response-params/bin/expand-response-params: ELF 64-bit LSB executable, ARM aarch64, version 1 (SYSV), dynamically linked, interpreter /nix/store/6aqa4qjkx4q1zxinkrp14r2k1k13ph8p-glibc-2.26-131/lib/ld-linux-aarch64.so.1, for GNU/Linux 3.7.0, not stripped
```

The 3.17.0 entries are all from qt 5.10.1 (see issue linked at top of this).

3.2.0 path I selected arbitrarily is also cached:

```
$ nix path-info /nix/store/z03423p0sw9ds5mh0incv2j2638mibn7-glibc-2.26-75-bin/bin/iconv --store https://cache.nixos.org --json|jq                         12:40:03 on 18-05-16
[
  {
    "path": "/nix/store/z03423p0sw9ds5mh0incv2j2638mibn7-glibc-2.26-75-bin",
    "narHash": "sha256:0dz8gbhklc59fqw7gxgnc2yqfrq6gjpdfkqhixxpc72zvblh9n9x",
    "narSize": 2613568,
    "references": [
      "/nix/store/asz8g320r00flkzr1biyh83hr3faqxna-glibc-2.26-75",
      "/nix/store/z03423p0sw9ds5mh0incv2j2638mibn7-glibc-2.26-75-bin"
    ],
    "deriver": "/nix/store/vwh6389vfr6bxsqd3dzn39mdca0xvnqp-glibc-2.26-75.drv",
    "signatures": [
      "cache.nixos.org-1:e3K+uN9ne1rfeGPFlfNFfl/OxoE1wYefG6YzIGBUox3SWuxNhF0Ld7UWiAobhfh0Dq44uMz4zMdeDEsB0TCkDA=="
    ],
    "url": "nar/1x83i8x3hlhhgyd4rp1ykavjrcip7fi652zdyh0y57mx0ii15rgm.nar.xz",
    "downloadHash": "sha256:1x83i8x3hlhhgyd4rp1ykavjrcip7fi652zdyh0y57mx0ii15rgm",
    "downloadSize": 648256
  }
]
```

Actually here's the list of paths (remember this is very biased --who knows what I have in my nix store or why!-- but I'm sharing in case it's useful/helpful),
but with the large number of "2.6.32" entries removed:

```
$ grep -v "^2.6.32," check.log | sort -k1,1 -t, -V|gist -p
```

https://gist.github.com/dcbb74612e5b9c1143971a2115d03cfe

-----------

* What kernel version is "okay" to require "generally"? (assuming we don't just treat this field being set as a bug regardless of version, which may make sense)
* Is it okay in special circumstances to require a higher version?

Honestly I'm surprised to see 3.2.0 paths-- although I'm not sure if they're created on master or 18.03 or where they're from.
