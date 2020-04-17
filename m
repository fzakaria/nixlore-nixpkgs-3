From: "momeni" <momeni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cnijfilter: add 3.80
Date: Fri, 17 Apr 2020 16:47:07 +0000
Message-ID: <65469.c615351127@nixpkgs.nixlore.dev>
In-Reply-To: <65469@nixpkgs.nixlore.dev>
References: <65469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65469#issuecomment-615351127
X-GitHub-Login: momeni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About the ArchLinux packages, the [common build code](https://aur.archlinux.org/cgit/aur.git/tree/buildfiles.patch?h=cnijfilter-common) recursively builds a subset of source folders which can be used as shared libraries. They are independent of printer version. Another set of folders (_lgmon, ppd, cnijfilter, printui, cngpijmon_) must be compiled once for each printer version as their `autogen.sh` script needs `--program-suffix=<printercode>` option. See [line 652 of mp640](https://aur.archlinux.org/cgit/aur.git/tree/mychanges.patch?h=cnijfilter-mp640) as an example. Printer-specific outputs are placed under the corresponding three letter folder (356, 357, ...) which is specified in `cnijfilter-common.spec` file.
New upstream versions are not released for some old printer models, however, new versions do not ship major changes too and the latest common package version can work with older (but patched) printer-specific versions; here is the [list of patches](https://aur.archlinux.org/cgit/aur.git/tree/?h=cnijfilter-mp640).
