From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create NixTeX
Date: Mon, 31 Aug 2015 09:20:06 +0000
Message-ID: <287.c136310741@nixpkgs.nixlore.dev>
In-Reply-To: <287@nixpkgs.nixlore.dev>
References: <287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287#issuecomment-136310741
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, after lots of work, it seems very good to me, at least for standard LaTeX stuff. See [basic user docs](https://github.com/vcunat/nixpkgs/blob/p/tex-space-stdenv/pkgs/tools/typesetting/tex/texlive-new/default.nix).

It would be nice if you tested it on your use cases, especially if you use something less usual than LaTeX with some extra packages. My branch is based on a binary-cached channel, so you should get most things fast.

Note that ATM the standard LaTeX env (`texlive.combined.scheme-basic`) uses **~70 MB** (!) of texlive packages + perl and bash (~60 MB :), and it depends on no heavy stuff, e.g. no X, even during build time.
