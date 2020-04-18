From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] tree-wide: add missing parent icon themes
Date: Sat, 18 Apr 2020 02:47:46 +0000
Message-ID: <85229.c615543599@nixpkgs.nixlore.dev>
In-Reply-To: <85229@nixpkgs.nixlore.dev>
References: <85229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85229#issuecomment-615543599
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now there is a setup hook in `hicolor-icon-themes` that, for each installed icon theme, finds its parent themes by looking at `theme.index`. Then each parent theme is searched among the dependencies. If found the parent theme directory is linked at `$out/share/icons`.

The dependencies providing parent icon themes should be propagated.

It works for indirect inheritance.

I have also tried to fix all packages providing icon themes in nixpkgs in order to indicate the dependencies needed to find the parent themes.
