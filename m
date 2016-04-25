From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Search path fixes, v2
Date: Mon, 25 Apr 2016 11:26:15 +0000
Message-ID: <14694.c214272913@nixpkgs.nixlore.dev>
In-Reply-To: <14694@nixpkgs.nixlore.dev>
References: <14694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14694#issuecomment-214272913
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ouch, it accidentally uncovered a bug in gcc wrapper D:
Specifically, old code in `pkgs/build-support/cc-wrapper/default.nix`:

```
  binutils_bin = if nativeTools then "" else binutils.bin or binutils;
```

This incorrectly resolved to `binutils.dev` (because `.bin` doesn't exist). It resolves to `binutils.out` now.
