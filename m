From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sngrep: init at 1.4.6
Date: Sat, 13 Jul 2019 00:36:42 +0000
Message-ID: <62769.c511071609@nixpkgs.nixlore.dev>
In-Reply-To: <62769@nixpkgs.nixlore.dev>
References: <62769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62769#issuecomment-511071609
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think, autoreconf runs the `bootstrap.sh` script.

That is correct. `autoreconfHook` just runs `autoreconf`:

https://github.com/NixOS/nixpkgs/blob/914a8f543a2f156dd67c2547a75876196d275621/pkgs/build-support/setup-hooks/autoreconf.sh#L5

You should use

```
preConfigure = ''
  ./bootstrap.sh
'';
```

when upstream suggests it. (Even though in modern autotools projects, that script should not do anything other than invoke `autoreconf`)
