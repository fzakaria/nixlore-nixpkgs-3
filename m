From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perf: Point tipdir to path in $out (please backport to 16.03)
Date: Wed, 13 Jul 2016 18:49:54 +0000
Message-ID: <16818.c232450842@nixpkgs.nixlore.dev>
In-Reply-To: <16818@nixpkgs.nixlore.dev>
References: <16818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16818#issuecomment-232450842
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll add this to the commit message when I update it, but:

```
$ nixos-version
16.03.1073.73e28bc (Emu)

$ nix-shell -p linuxPackages_latest.perf
```

then inside that shell:

```
$ time sudo perf record -e block:block_rq_issue -ag
^C[ perf record: Woken up 1 times to write data ]
[ perf record: Captured and wrote 1.426 MB perf.data (7 samples) ]


real    0m3.468s
user    0m0.126s
sys 0m0.171s

$ sudo perf report

in the ncurses output:
Cannot load tips.txt file, please install perf!
```
