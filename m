From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CUPS version bump.
Date: Thu, 12 Jun 2014 14:00:53 +0000
Message-ID: <2906.c45894683@nixpkgs.nixlore.dev>
In-Reply-To: <2906@nixpkgs.nixlore.dev>
References: <2906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2906#issuecomment-45894683
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, `nix-build` is definitely not enough, as there are also filters. And they won't build.

```
make: *** No rule to make target `pdftops'.  Stop.
```

And indeed:

```
FILTERS =       \
                commandtops \
                gziptoany \
                pstops \
                rastertoepson \
                rastertohp \
                rastertolabel \
                rastertopwg
```

I did my own investigation and found that some filters (pdftopdf included) are [now](http://www.cups.org/str.php?L3930) maintained by the [OpenPrinting folks](http://www.linuxfoundation.org/collaborate/workgroups/openprinting/pdfasstandardprintjobformat). The good news is that I think this part can be safely stolen from #1120.

I don't have time to do this now, so @edwtjo, you'll have to do that if you wish to finish this pull request. Otherwise I'll look into it, but not soon (I was going to do this anyway some day this summer).
