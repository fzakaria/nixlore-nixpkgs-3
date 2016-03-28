From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.combine: patch paths into texmf.cnf instead of environment variables
Date: Mon, 28 Mar 2016 06:50:08 +0000
Message-ID: <12768.c202266793@nixpkgs.nixlore.dev>
In-Reply-To: <12768@nixpkgs.nixlore.dev>
References: <12768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12768#issuecomment-202266793
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, there are more problems, e.g. try comparing logs of `texlive.combined.scheme-small` &ndash; now we're getting these error messages:

```
patching script interpreter paths in /nix/store/vlghy30hh8a41z2n54pii245va0g0idz-texlive-combined-small-2015/bin/fmtutil
/nix/store/vlghy30hh8a41z2n54pii245va0g0idz-texlive-combined-small-2015/bin/fmtutil: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/0vmf0vmzbgj1yfwy2j28jp3fysavmqvf-perl-5.22.1/bin/perl "
texlinks: config file `fmtutil.cnf' not found.
fmtutil: fmtutil is using the following fmtutil.cnf files (in precedence order):
fmtutil: fmtutil is using the following fmtutil.cnf file for writing changes:
fmtutil:   /nix/store/texmf-config/web2c/fmtutil.cnf
updmap will read the following updmap.cfg files (in precedence order):
updmap may write changes to the following updmap.cfg file:
  /nix/store/texmf-config/web2c/updmap.cfg
[...]
```
