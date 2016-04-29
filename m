From: "NotaseCretagen" <NotaseCretagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Manual: misleading description for '' multi-line quotes
Date: Fri, 29 Apr 2016 11:26:28 +0000
Message-ID: <15076.c215688213@nixpkgs.nixlore.dev>
In-Reply-To: <15076@nixpkgs.nixlore.dev>
References: <15076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15076#issuecomment-215688213
X-GitHub-Login: NotaseCretagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess, but to me, reading `preceding whitespace is automatically stripped from each line` , I assume it means:

``` nix
{
  a = ''
line1
#   line2
line3'';
}
```

(for the example above)

OR for an example like this:

``` nix
{
  a = ''
    line1
  # line2
    line3'';
}
```

I would assume it becomes:

``` nix
{
  a = ''
line1
# line2
line3'';
}
```

but instead, it actually becomes:

``` nix
{
  a = ''
  line1
# line2
  line3'';
```

To me, `indentation is intelligently removed.` as it says in that other place tells me quite a different story than the first quote.

Anyway, it's no big deal, but as a newcomer reading that, that's what I expected vs. what actually happens. Worth knowing, I guess, if anyone's willing to change the wording to avoid misunderstanding...

Cheers!
