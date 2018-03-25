From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Make "localizations" sane again
Date: Sun, 25 Mar 2018 02:58:30 +0000
Message-ID: <37012.c375941609@nixpkgs.nixlore.dev>
In-Reply-To: <37012@nixpkgs.nixlore.dev>
References: <37012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37012#issuecomment-375941609
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 Looks like there is some breakage, but hopefully it's not too bad:

gobject-introspection is now failing: https://hydra.nixos.org/build/71894082/nixlog/1

```
ld: library not found for -liconv
```

Any idea why it's running the libiconv setup-hook in gobject-introspection (it only needs libintl)?
