From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Speed up parsing @args.rsp compiler arguments
Date: Sat, 17 Jun 2017 17:28:00 +0000
Message-ID: <26554.c309228709@nixpkgs.nixlore.dev>
In-Reply-To: <26554@nixpkgs.nixlore.dev>
References: <26554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26554#issuecomment-309228709
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It certainly is slower than parsing with eval in the release:
```sh
args=$(<"${p:1}")
eval 'for arg in '${args//$/\\$}'; do params+=("$arg"); done'
```
which incorrectly parses some files with `$` and `\`. (Correct parsing is documented [here](https://gcc.gnu.org/onlinedocs/gcc/Overall-Options.html#index-fdump-go-spec). In fact [this](https://github.com/NixOS/nixpkgs/commit/175461e09b4631d87716308431b5f83fb2db396e) workaround fixed some cases and broke the one that I noticed in #25205.)
