From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] haskell generic-builder: Use strictDeps always
Date: Sun, 03 Jun 2018 23:13:07 +0000
Message-ID: <41420.c394199464@nixpkgs.nixlore.dev>
In-Reply-To: <41420@nixpkgs.nixlore.dev>
References: <41420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41420#issuecomment-394199464
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 Actually, it seems that what happens when you enable crossConfig/stictDeps with the stack builder is that all of the haskell-gi generated bindings fail with 

```
setup: The program 'pkg-config' version >=0.9.0 is required but it could not
```

I suspect that this is probably because the paths that are passed to the stack build are not properly inherited in the builds for each haskell package, but I have to say that I'm pretty out of my depth with this haskell/stack/nix stuff.
