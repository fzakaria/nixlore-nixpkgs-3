From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnupg22: reproducible build
Date: Sun, 07 Jun 2020 12:12:53 +0000
Message-ID: <87908.c640208892@nixpkgs.nixlore.dev>
In-Reply-To: <87908@nixpkgs.nixlore.dev>
References: <87908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87908#issuecomment-640208892
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti This would require that we set `SOURCE_DATE_EPOCH` to a value derived from the source.

Currently (nixpkgs/master) we get:
```
$ head -n 3 /nix/store/rak06773gwr9mcycz8p7mnd71zwj1fzj-gnupg-2.2.19/share/info/gnupg.info
This is gnupg.info, produced by makeinfo version 6.5 from gnupg.texi.

This is the 'The GNU Privacy Guard Manual' (version 2.2.19, May 2020).
```

Using the upstream patch without further adjustment would result into something like

```
$ head -n 3 /nix/store/???-gnupg-2.2.19/share/info/gnupg.info
This is gnupg.info, produced by makeinfo version 6.5 from gnupg.texi.

This is the 'The GNU Privacy Guard Manual' (version 2.2.19, January 1970).
```

So my preference is to either keep the simple `touch` on the timestamp file included with the sourceode to prevent rebuilding it or extracting its value into `SOURCE_DATE_EPOCH` in a `preBuild` hook.

edit to keep context: we patch a path in the source for the info file, which then triggers the make-rule for updating the timestamp file, leaking the build time into the info pages.
