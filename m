From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libffi stopped working recently on nixos-rebuild
Date: Tue, 18 Dec 2018 14:50:02 +0000
Message-ID: <52283.c448245854@nixpkgs.nixlore.dev>
In-Reply-To: <52283@nixpkgs.nixlore.dev>
References: <52283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52283#issuecomment-448245854
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh ok, I suppose blocking only on "important" things makes sense.

Also, thinking about it a little more, I'm not entirely sure libbfd needs to be in `propagatedBuildInputs` (vs `nativeBuildInputs`). Running ldd on an older unar, `libbfd` doesn't show up anywhere. That could be either because it was being statically linked, or because it was only used at build time. (I'm somewhat familiar with libbdf from work I did years ago, but not at all familiar with libffi.)
