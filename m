From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pdfjam needs pdflatex
Date: Mon, 24 Oct 2016 17:42:54 +0000
Message-ID: <19826.c255812040@nixpkgs.nixlore.dev>
In-Reply-To: <19826@nixpkgs.nixlore.dev>
References: <19826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19826#issuecomment-255812040
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it the same pdfjam, which is included in texlive?

```
$ ls -la $(which pdfjam)
lrwxrwxrwx 1 root root 76 Jan  1  1970 /run/current-system/sw/bin/pdfjam -> /nix/store/p8nksz59jdq71g3y79b7b2rywvx8j9mw-texlive-combined-2016/bin/pdfjam*
$ pdfjam --version
2.08
```

I had never problems with it, when joining/reshaping lecture notes - it should support any pdf version, latex does.

**Update** It seems to be the same, we can remove it, since it we still have this package in texlive.
