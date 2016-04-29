From: "NotaseCretagen" <NotaseCretagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Manual: misleading description for '' multi-line quotes
Date: Fri, 29 Apr 2016 11:47:30 +0000
Message-ID: <15076.c215691296@nixpkgs.nixlore.dev>
In-Reply-To: <15076@nixpkgs.nixlore.dev>
References: <15076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15076#issuecomment-215691296
X-GitHub-Login: NotaseCretagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's another (good)explanation [here](https://nixos.org/nix/manual/#ssec-values), as:

> The second way to write string literals is as an indented string, which is enclosed between pairs of double single-quotes, like so:
> 
> ```
> ''
>   This is the first line.
>   This is the second line.
>     This is the third line.
> ''
> ```
> 
> This kind of string literal intelligently strips indentation from the start of each line. To be precise, it strips from each line a number of spaces equal to the minimal indentation of the string as a whole (disregarding the indentation of empty lines). For instance, the first and second line are indented two space, while the third line is indented four spaces. Thus, two spaces are stripped from each line, so the resulting string is
> 
> ```
> "This is the first line.\nThis is the second line.\n  This is the third line.\n"
> ```
> 
> Note that the whitespace and newline following the opening '' is ignored if there is no non-whitespace text on the initial line.
