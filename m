From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghc: support musl-native!
Date: Fri, 13 Jul 2018 19:07:30 +0000
Message-ID: <43369.c404925693@nixpkgs.nixlore.dev>
In-Reply-To: <43369@nixpkgs.nixlore.dev>
References: <43369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43369#issuecomment-404925693
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill Ah, OK! Thanks for these explanations, I really need those. I'm fine with Haskell and linkers but I'm still quite new to how nixpkgs actually does cross-compilation things and what functions are available, so definitely point out when I'm doing things that are more complicated than they should be.

I'm hitting one problem: On your old commit, I did

```
"--extra-lib-dirs=${pkgs.libiconv.override { enableStatic = true; }}/lib"
```

this now fails with `error: attribute 'override' missing`. I'm not sure why that is; I can't locate anything in `libiconv` that would result in `override` no longer working.
