From: "debrouxl" <debrouxl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: TiLP
Date: Wed, 27 Nov 2024 15:23:54 +0000
Message-ID: <76098.c2504152186@nixpkgs.nixlore.dev>
In-Reply-To: <76098@nixpkgs.nixlore.dev>
References: <76098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76098#issuecomment-2504152186
X-GitHub-Login: debrouxl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libti*/gfm/tilp upstream here. TILP was rewritten to use GTK+Builder over a decade ago :)

You might be mixing up TILP/glade with:
* the much smaller GFM, which keeps using libglade because nobody spent time converting it to GTK+Builder or rewriting it to use Qt;
* the fact that old versions of the Windows installer for TILP depended on the gladewin32 GTK+ runtime flavor;
* the fact that although the code was largely ported to GTK+3 years ago, the primary version of GTK+ used by TILP (on the maintainer side) remains GTK+2, because Windows and questionable deployment practices (bundling DLLs !) advised by GTK+, despite bundled DLLs historically being a major source of TILP user and developer pain.
