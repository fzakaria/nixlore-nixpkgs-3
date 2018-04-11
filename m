From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gap: 4r8p3 -> 4r8p10
Date: Wed, 11 Apr 2018 11:49:07 +0000
Message-ID: <38754.c380424159@nixpkgs.nixlore.dev>
In-Reply-To: <38754@nixpkgs.nixlore.dev>
References: <38754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38754#issuecomment-380424159
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are all packages in the `pkg` folder actually needed or are some of them optional? Here are the worst offenders:

```
→ du -hs pkg/* | sort -h | tail -n20                                                build-dir
8.1M	pkg/loops
8.8M	pkg/orb-4.7.6
9.8M	pkg/guava-3.13
9.9M	pkg/corelg
13M	pkg/digraphs-0.11.0
13M	pkg/fining
15M	pkg/factint-1.6.0
18M	pkg/sonata
21M	pkg/unitlib-3.3.0
24M	pkg/smallsemi-0.6.11
29M	pkg/recog-1.2.5
30M	pkg/kbmag-1.5.4
36M	pkg/carat
47M	pkg/rcwa-4.6.1
49M	pkg/ctbllib
73M	pkg/irredsol-1.4
74M	pkg/sglppow
139M	pkg/Hap1.12
229M	pkg/tomlib
245M	pkg/simpcomp
```

So just removing the top 5 or something would already have much of the benefit.

Re: hydraPlatforms: Rebuilding took ~7min (with tests) on my pc, so I don't think we should disable hydra build.
