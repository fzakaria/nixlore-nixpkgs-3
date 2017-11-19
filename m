From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bash relocation GLIBC error
Date: Sun, 19 Nov 2017 12:30:38 +0000
Message-ID: <31541.c345512955@nixpkgs.nixlore.dev>
In-Reply-To: <31541@nixpkgs.nixlore.dev>
References: <31541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31541#issuecomment-345512955
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realised this is caused by my `LD_PRELOAD`

```
 ❯ echo $LD_PRELOAD
/nix/store/ilj8ck1zld2n762i45zw8sp2cl517y0j-rxvt-unicode-with-perl-with-unicode3-9.22/lib/urxvt/rxvtwcwidth.so
```

I'm using the rxvtwcwidth patch found here https://aur.archlinux.org/packages/rxvt-unicode-wcwidthcallback/; it used to work just fine, so I wonder what changed.
