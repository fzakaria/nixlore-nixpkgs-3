From: "dckc" <dckc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: missing icons in tortoisehg toolbar
Date: Sat, 27 Feb 2016 22:16:05 +0000
Message-ID: <13507.c189738495@nixpkgs.nixlore.dev>
In-Reply-To: <13507@nixpkgs.nixlore.dev>
References: <13507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13507#issuecomment-189738495
X-GitHub-Login: dckc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I see what's going on:

we have

```
     substituteInPlace $sourceRoot/setup.py \
       --replace "/usr/share/" "$out/share/"
```

at [line 20 of tortoisehg/default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/version-management/tortoisehg/default.nix#L20)

but 3.6 was released Dec 9 (at f444d62), and previous to that, on June 8, `setup.py` was changed:

> The installation paths should be calculated from --prefix and --root.

[e8655ee](https://bitbucket.org/tortoisehg/thg/commits/e8655ee7414d4b9df5856b586099e3773f947382)
