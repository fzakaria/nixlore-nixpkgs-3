From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: 2017 -> 2017-final
Date: Thu, 09 Aug 2018 12:45:14 +0000
Message-ID: <40826.c411744621@nixpkgs.nixlore.dev>
In-Reply-To: <40826@nixpkgs.nixlore.dev>
References: <40826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40826#issuecomment-411744621
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we do have perlPackages.FileSlurper. Not sure if that's the same though.

I forgot to change it in `all-packages.nix`. That's why I got an "called without ..." error.

> can you please test if this fixes your issue

Sadly not. I also tried to use `biber-2.10` but always got
```
INFO - This is Biber 2.11
INFO - Logfile is 'main.blg'
Use of bare << to mean <<"" is deprecated at /nix/store/yc4pis59v6lh2ys7g1p6bc4vkd3jjd7k-perl-biber-2.11/lib/perl5/site_perl/5.24.4/Biber/Output/bbl.pm line 42.
ERROR - Error loading data source package 'Biber::Output::bbl': syntax error at /nix/store/yc4pis59v6lh2ys7g1p6bc4vkd3jjd7k-perl-biber-2.11/lib/perl5/site_perl/5.24.4/Biber/Output/bbl.pm line 42, near "<<~"
Compilation failed in require at (eval 364) line 2.

INFO - ERRORS: 1
```
[`git blame`](https://github.com/plk/biber/blame/ed78e0911ccf5348795a3111224441d3cc404737/lib/Biber/Output/bbl.pm#L42) shows a commit with the message `Using new here-doc indentation for perl 5.26`. Maybe we need to use that version of Perl? However, I have no idea how to do that as there seems to be no such thing as `perl526Packages`.

Btw, the error can also be reproduced by setting `doCheck = true`.
