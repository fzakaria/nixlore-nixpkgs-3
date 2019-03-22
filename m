From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elasticsearch-curator: add top-level package using older click
Date: Fri, 22 Mar 2019 19:01:49 +0000
Message-ID: <58031.c475743139@nixpkgs.nixlore.dev>
In-Reply-To: <58031@nixpkgs.nixlore.dev>
References: <58031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58031#issuecomment-475743139
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is there any way we can avoid it on the default click?

Yes, if we override `patches` inside `all-packages.nix`. I tried setting different `patches`, depending on the version, but that seems to be evaluated before `overridePythonAttrs` happens.

> I'm a bit worried about the downstream builds from this 

I wouldn't worry about the rebuilds though: `diff -r` doesn't show any difference between the result of `nix-build -A python3.pkgs.click` before and after the commit. The only other place where click seems to be override (found using `grep -rP "click\s*=" pkgs/`) was amended.
