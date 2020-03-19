From: "jethrokuan" <jethrokuan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dvipng extremely slow
Date: Thu, 19 Mar 2020 07:24:39 +0000
Message-ID: <82923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82923
X-GitHub-Login: jethrokuan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A behaviour I'm observing on my Nix machines is that dvipng takes a long time to render the `.png` image from `.dvi`, about 9 times slower than imagemagick.

**To Reproduce**

1. Install the packages:
```
environment.systemPackages = with pkgs; [
  texlive.combined.scheme-medium
  imagemagick
  hyperfine
]
```
2. Create a test latex file:
```
cat >test.tex <<EOF
\documentclass[12pt]{article}
\begin{document}
Hello world!
\$Hello world!\$ %math mode
\end{document}
EOF
```
2. Create the `.dvi` file: `latex test.tex`

3. Run the benchmarks:
```
❯ hyperfine "dvipng -T tight -o test.png test.dvi" "convert -trim -antialias test.dvi -quality 100 test.png"
Benchmark #1: dvipng -T tight -o test.png test.dvi
  Time (mean ± σ):      1.531 s ±  0.015 s    [User: 1.373 s, System: 0.163 s]
  Range (min … max):    1.511 s …  1.550 s    10 runs
 
Benchmark #2: convert -trim -antialias test.dvi -quality 100 test.png
  Time (mean ± σ):     169.9 ms ±   2.5 ms    [User: 162.4 ms, System: 21.3 ms]
  Range (min … max):   166.1 ms … 174.6 ms    17 runs
 
Summary
  'convert -trim -antialias test.dvi -quality 100 test.png' ran
    9.01 ± 0.16 times faster than 'dvipng -T tight -o test.png test.dvi'
```
**Expected behavior**
Expect `dvipng` to be as performant as `convert`.

**Additional context**
This behaviour is observed because in previewing Emacs latex fragments, `dvipng` is the default command used, and I've noticed this to be significantly slower than on other distros.

**Additional Information**
Not sure if this is related, but I'm seeing:
```
❯ dvipng -T tight -o test.png test.dvi
This is /nix/store/f0jhg8ax2hpnnm6x6aw30x11mxfjrd4q-texlive-dvipng.bin-2019/bin/dvipng 1.16 Copyright 2002-2015, 2019 Jan-Ake Larsson
warning: kpathsea: configuration file texmf.cnf not found in these directories: /nix/store/f0jhg8ax2hpnnm6x6aw30x11mxfjrd4q-texlive-dvipng.bin-2019/bin:/nix/store/f0jhg8ax2hpnnm6x6aw30x11mxfjrd4q-texlive-dvipng.bin-2019/bin/share/texmf-lo
cal/web2c:/nix/store/f0jhg8ax2hpnnm6x6aw30x11mxfjrd4q-texlive-dvipng.bin-2019/bin/share/texmf-dist/web2c:/nix/store/f0jhg8ax2hpnnm6x6aw30x11mxfjrd4q-texlive-dvipng.bin-2019/bin/share/texmf/web2c:/nix/store/f0jhg8ax2hpnnm6x6aw30x11mxfjrd4q
-texlive-dvipng.bin-2019/bin/texmf-local/web2c:/nix/store/f0jhg8ax2hpnnm6x6aw30x11mxfjrd4q-texlive-dvipng.bin-2019/bin/texmf-dist/web2c:/nix/store/f0jhg8ax2hpnnm6x6aw30x11mxfjrd4q-texlive-dvipng.bin-2019/bin/texmf/web2c:/nix/store/f0jhg8a
x2hpnnm6x6aw30x11mxfjrd4q-texlive-dvipng.bin-2019:/nix/store/f0jhg8ax2hpnnm6x6aw30x11mxfjrd4q-texlive-dvipng.bin-2019/share/texmf-local/web2c:/nix/store/f0jhg8ax2hpnnm6x6aw30x11mxfjrd4q-texlive-dvipng.bin-2019/share/texmf-dist/web2c:/nix/
store/f0jhg8ax2hpnnm6x6aw30x11mxfjrd4q-texlive-dvipng.bin-2019/share/texmf/web2c:/nix/store/f0jhg8ax2hpnnm6x6aw30x11mxfjrd4q-texlive-dvipng.bin-2019/texmf-local/web2c:/nix/store/f0jhg8ax2hpnnm6x6aw30x11mxfjrd4q-texlive-dvipng.bin-2019/tex
mf-dist/web2c:/nix/store/f0jhg8ax2hpnnm6x6aw30x11mxfjrd4q-texlive-dvipng.bin-2019/texmf/web2c:/nix/texmf-local/web2c:/nix/store:/nix/store/share/texmf-local/web2c:/nix/store/share/texmf-dist/web2c:/nix/store/share/texmf/web2c:/nix/store/t
exmf-local/web2c:/nix/store/texmf-dist/web2c:/nix/store/texmf/web2c.
/nix/store/f0jhg8ax2hpnnm6x6aw30x11mxfjrd4q-texlive-dvipng.bin-2019/bin/dvipng warning: cannot find ps2pk.map, nor psfonts.map 
kpathsea: Running mktexpk --mfmode cx --bdpi 300 --mag 1+100/300 --dpi 400 cmr12
mktexpk: /home/jethro/.texlive2019/texmf-var/fonts/pk/cx/public/cm/cmr12.400pk already exists.

kpathsea: Running mktexpk --mfmode cx --bdpi 300 --mag 1+100/300 --dpi 400 cmmi12
mktexpk: /home/jethro/.texlive2019/texmf-var/fonts/pk/cx/public/cm/cmmi12.400pk already exists.
[1]
```
perhaps dvipng is performing some extra work, making it slow. Any way to make this go away?

**Metadata**
- system: `"x86_64-linux"`
 - host os: `Linux 5.5.3, NixOS, 20.09.git.92176bc (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(jethro): `"home-manager"`
 - nixpkgs: `/home/jethro/nix-config/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82923
