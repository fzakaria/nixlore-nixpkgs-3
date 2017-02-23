From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [doc] Add example on how to override compile flags for a package
Date: Thu, 23 Feb 2017 21:38:21 +0000
Message-ID: <23123.c282129426@nixpkgs.nixlore.dev>
In-Reply-To: <23123@nixpkgs.nixlore.dev>
References: <23123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23123#issuecomment-282129426
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To me, the complexity of this overshadows the point; this'd be clearer:
```
foo.overrideAttrs (attrs: {
  NIX_CFLAGS_COMPILE = (attrs.NIX_CFLAGS_COMPILE or "") + " -fgo-fast"
})
```
or some variation thereof. I also think it's redundant to say that it compiles foo with the listed flags: it is self-evident.

EDIT: syntax error
