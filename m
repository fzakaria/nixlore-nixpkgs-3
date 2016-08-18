From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] wine: re-enable winewow
Date: Thu, 18 Aug 2016 23:22:53 +0000
Message-ID: <17783.c240886325@nixpkgs.nixlore.dev>
In-Reply-To: <17783@nixpkgs.nixlore.dev>
References: <17783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17783#issuecomment-240886325
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wine staging builds on recent gcc for me, so +1 for the first commit.

I'm not sure about defaulting to wow on 64bit. Are we sure that the previous closure bloat was just due to compilation with gcc 4.9?

Btw, to see the size of the closure of a package, use

```
du -chs $(nix-store -qR `which wine`)
```

I'm currently rebuilding my system with `wine32` to get a sense for the impact on system closure size.
