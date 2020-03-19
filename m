From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dvipng extremely slow
Date: Thu, 19 Mar 2020 08:06:11 +0000
Message-ID: <82923.c601042031@nixpkgs.nixlore.dev>
In-Reply-To: <82923@nixpkgs.nixlore.dev>
References: <82923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82923#issuecomment-601042031
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this:
```
Benchmark #1: dvipng -T tight -o test.png test.dvi
  Time (mean ± σ):     914.2 ms ±  16.1 ms    [User: 574.7 ms, System: 229.2 ms]
  Range (min … max):   893.3 ms … 942.3 ms    10 runs
 
Benchmark #2: convert -trim -antialias test.dvi -quality 100 test.png
  Time (mean ± σ):     165.0 ms ±   1.6 ms    [User: 126.0 ms, System: 29.8 ms]
  Range (min … max):   163.0 ms … 169.4 ms    17 runs
 
Summary
  'convert -trim -antialias test.dvi -quality 100 test.png' ran
    5.54 ± 0.11 times faster than 'dvipng -T tight -o test.png test.dvi'
```

@jethrokuan Do you think you could bring this up with the upstream? https://lists.nongnu.org/mailman/listinfo/dvipng
