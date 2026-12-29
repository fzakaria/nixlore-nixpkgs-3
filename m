From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinx: support older Python versions
Date: Tue, 29 Dec 2026 12:28:13 +0000
Message-ID: <608698.c8185468573@nixpkgs.nixlore.dev>
In-Reply-To: <608698@nixpkgs.nixlore.dev>
References: <608698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608698#issuecomment-8185468573
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like there is something weird going on with `python3.pkgs.sh` across Python3 versions (which your change doesn't even seem to affect), it seems to fail a lot, I rebuild the version that somehow passed on Hydra and I get two tests to fail locally (`test_bad_sig_raise_exception` and `test_ok_code_ignores_bad_sig_exception`), reliably, multiple `x86_64-linux` machines both AMD and Intel, `-j1` included. 

I guess your setup is somehow friendlier to this package? Maybe kernel version matters?
