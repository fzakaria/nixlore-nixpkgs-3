From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [RFC] A large batch of cross-compilation fixes
Date: Mon, 26 Feb 2018 16:09:36 +0000
Message-ID: <30882.c368554200@nixpkgs.nixlore.dev>
In-Reply-To: <30882@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882#issuecomment-368554200
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. Are we okay with continuing to pepper expressions with `doCheck = stdenv.buildPlatform == stdenv.hostPlatform`?

Are we? Why are you still doing this instead of adding this line to `stdenv.mkDerivation`?

I would split this into multiple (at least two) PRs: the `buildInputs -> nativeBuildInputs` fixes (as these are pretty trivial to agree upon) and the rest.
Current version makes too many untrivial changes to untrivial number of packages, this is impossible to test.

Also, from a cursory glance

- pkgs/development/libraries/libxslt/default.nix says

```
# TODO move cryptoSupport as last flag, when upgrading libxslt
```

and you ignore it and make the expression even uglier.

- Why do you add `stdenv.cc` to various inputs? Isn't it supposed to be already there by default?
