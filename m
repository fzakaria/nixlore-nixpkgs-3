From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive-new: fix wrong xdvi md5.run
Date: Sun, 07 Aug 2016 08:26:53 +0000
Message-ID: <17347.c238070403@nixpkgs.nixlore.dev>
In-Reply-To: <17347@nixpkgs.nixlore.dev>
References: <17347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17347#issuecomment-238070403
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I couldn't generate font because there is no `mktexmf` tool in `texlive-new` from `scheme-full`

@igsha: that shouldn't be happening (when including any scheme), and I can't reproduce it on master.

```
$ nix-build -Q -A texlive.combined.scheme-full
$ ls ./result/bin/mktex*
./result/bin/mktexfmt@  ./result/bin/mktexlsr*  ./result/bin/mktexmf*  ./result/bin/mktexpk*  ./result/bin/mktextfm*
```

I suspect you don't know about the docs: http://nixos.org/nixpkgs/manual/#sec-language-texlive
