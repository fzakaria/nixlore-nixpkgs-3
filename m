From: "league" <league@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hard-coded /usr/share in canon-cups-ufr2-2.90
Date: Fri, 20 Jan 2017 15:55:07 +0000
Message-ID: <21955.c274106538@nixpkgs.nixlore.dev>
In-Reply-To: <21955@nixpkgs.nixlore.dev>
References: <21955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21955#issuecomment-274106538
X-GitHub-Login: league
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dug a little deeper. The CUPS log file shows the executable that (I think) is failing, it's `lib/cups/filter/pstoufr2cpca`. This one was not wrapped at all, so I tried this:

```
    wrapProgram "$out/lib/cups/filter/pstoufr2cpca" \
      --set NIX_REDIRECTS /usr/share/cnpkbidi=$out/share/cnpkbidi
```

Trying the test page again, CUPS picks up the new wrapped executable but the error is the same.

Using `strings`, that executable doesn't itself refer to `/usr/share`; and using `ldd`, the executable doesn't appear to link the shared object that does contain `/usr/share` (`lib32/libcanonufr2.so.1.0.0`). Maybe it loads it at run-time, but I'm doubtful: in the build script the lib32 stuff seems to apply only to the `c3pldrv` executable, not `pstoufr2cpca`. I added the `NIX_REDIRECTS` to the existing wrapper for `c3pldrv` too, but same result.

So, I don't know. For posterity, here's a CUPS log fragment:
https://gist.github.com/league/25ada18a8907fc60115ae88d7b0a9c69
