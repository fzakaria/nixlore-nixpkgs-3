From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Major tesseract improvements
Date: Fri, 21 Dec 2018 23:52:37 +0000
Message-ID: <52379.c449525809@nixpkgs.nixlore.dev>
In-Reply-To: <52379@nixpkgs.nixlore.dev>
References: <52379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52379#issuecomment-449525809
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. If we split `bin` and `man`, we can't run `man tesseract` inside `nix-shell -p tesseract` (or even from profiles built with `nix-env`, I haven't tested that). So I'd strongly vote against that split.

Nope, that’s not true.

```
> du -Lhs /nix/store/kj687mc1zi37yg4c718d5lwla5cs4s47-tesseract-3.05.00
1.1G	/nix/store/kj687mc1zi37yg4c718d5lwla5cs4s47-tesseract-3.05.00
```

This means I have to download >300MB (and extract them to >1GB) just to read the manpages? That seems excessive to me, and was the reason I submitted https://github.com/NixOS/nixpkgs/pull/43973 in the first place.

At least the man/doc/devdoc outputs should be separate, even if lib/bin/dev are shared in out.
