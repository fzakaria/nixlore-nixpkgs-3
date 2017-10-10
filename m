From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] borgbackup: 1.0.11 -> 1.1.0
Date: Tue, 10 Oct 2017 19:39:10 +0000
Message-ID: <30287.c335584563@nixpkgs.nixlore.dev>
In-Reply-To: <30287@nixpkgs.nixlore.dev>
References: <30287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30287#issuecomment-335584563
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As suspected:
```
make: Entering directory '/tmp/nix-build-borgbackup-1.1.0.drv-0/borgbackup-1.1.0/docs'
sphinx-build -b singlehtml -d _build/doctrees   . _build/singlehtml
Running Sphinx v1.6.3
making output directory...

Exception occurred:
  File "conf.py", line 102, in <module>
    import guzzle_sphinx_theme
ModuleNotFoundError: No module named 'guzzle_sphinx_theme'
```
@indiscipline, could you explain how you managed to build this on NixOS?

> There is something weird going on here.

Indeed. It's also [based on a very old nixpkgs checkout](https://github.com/indiscipline/nixpkgs/commit/86fa63f20c5362946f3a3826b57c047537070a8a). Could you rebase, fix the hash, add the missing `guzzle_sphinx_theme` patch, and force-push?

Thanks!
