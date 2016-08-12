From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnupg: Fix gpgsm linking for gnupg 2.1.14
Date: Fri, 12 Aug 2016 16:27:09 +0000
Message-ID: <17642.c239493147@nixpkgs.nixlore.dev>
In-Reply-To: <17642@nixpkgs.nixlore.dev>
References: <17642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17642#issuecomment-239493147
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good! One alternative that I've seen in other packages is:

```
NIX_LDFLAGS = stdenv.lib.optionalString stdenv.isDarwin "-lintl";
```

The patch works just as well though.
