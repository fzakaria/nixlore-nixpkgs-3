From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dvipng extremely slow
Date: Thu, 19 Mar 2020 15:48:17 +0000
Message-ID: <82923.c601254972@nixpkgs.nixlore.dev>
In-Reply-To: <82923@nixpkgs.nixlore.dev>
References: <82923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82923#issuecomment-601254972
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a result on RHEL7-like system:
```
# hyperfine "dvipng -T tight -o test.png test.dvi" "convert -trim -antialias -density 100 test.dvi -quality 100 test.png" --warmup 50
Benchmark #1: dvipng -T tight -o test.png test.dvi
  Time (mean ± σ):       8.8 ms ±   2.0 ms    [User: 6.5 ms, System: 2.3 ms]
  Range (min … max):     7.3 ms …  19.9 ms    260 runs
 
  Warning: Statistical outliers were detected. Consider re-running this benchmark on a quiet PC without any interferences from other programs. It might help to use the '--warmup' or '--prepare' options.
 
Benchmark #2: convert -trim -antialias -density 100 test.dvi -quality 100 test.png
  Time (mean ± σ):     168.3 ms ±  22.9 ms    [User: 181.1 ms, System: 23.1 ms]
  Range (min … max):   147.5 ms … 237.0 ms    18 runs
 
Summary
  'dvipng -T tight -o test.png test.dvi' ran
   19.14 ± 5.05 times faster than 'convert -trim -antialias -density 100 test.dvi -quality 100 test.png'
```
