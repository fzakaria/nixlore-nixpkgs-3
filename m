From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnuplot: Improve startup performance
Date: Mon, 11 Jan 2016 10:58:19 +0000
Message-ID: <12321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12321
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before executing the gnuplot executable the environment variable `GDFONTPATH`
is populated with a list of font directories, which is obtained from `fc-list`.
In that process we iterated over each line and called `dirname` on it, which
introduces a performance hit for loading and executing the external executable
`dirname` every time.

The new version combines formatting options of `fc-list` and `bash` builtin
substring removal in order to avoid any calls to external programs within the
loop.

The author of this patch measured a 21 fold performance improvement:

old version:

```
$ time ./gnuplot_old/bin/gnuplot -e ''
real    0m3.932s
user    0m0.439s
sys     0m0.454s
```

new version:

```
$ time ./gnuplot_new/bin/gnuplot -e ''
real    0m0.184s
user    0m0.166s
sys     0m0.033s
```

The correctness of the value of `GDFONTPATH` was confirmed with the following
command and comparing its output between versions:

```
$ gnuplot -e 'print system("echo $GDFONTPATH")'
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12321
base-commit: 95d6a61f18fdd7aed1d14c65981e6c3e177ac6d3
