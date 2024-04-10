From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Crazy idea: run ShellCheck on scripts, mkDerivation, runCommand, etc.
Date: Wed, 10 Apr 2024 15:55:30 +0000
Message-ID: <21166.c2047920269@nixpkgs.nixlore.dev>
In-Reply-To: <21166@nixpkgs.nixlore.dev>
References: <21166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21166#issuecomment-2047920269
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> using an explicit allow list of shellcheck rules

I agree, if shellcheck doesn't already have an option to disable all stylistic rules and use only shell correctness rules, we should use an allowlist.

> Given the recent controversy around liblzma it should be evident that running shellcheck on everything requires trust and it would be prudent to be able to not trust shellcheck.

Indeed it would be nice to be able to disable it without mass rebuilds. I don't know if that's possible.

Regarding trust, it has pros and cons. One could equally argue that without shellcheck it is even easier to add e.g. underhanded behaviour into nixpkgs, e.g. with lack of correct shell quoting, which shellcheck does point out. E.g. `chown $mypath` vs `chown "$mypath"`, where the latter also allows `$mypath` to be `; arbitrary other code`.
