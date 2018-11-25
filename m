From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redshift: rework to use config file
Date: Sun, 25 Nov 2018 16:22:35 +0000
Message-ID: <50979.c441452678@nixpkgs.nixlore.dev>
In-Reply-To: <50979@nixpkgs.nixlore.dev>
References: <50979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50979#issuecomment-441452678
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah and I just read the description again, you mention the problems with unset attributes and that you didn't test it yet, disregard my comments on that. You can check whether a nested attribute exists with:

```nix
foo.bar ? baz.qux
```

And this also works even when `foo.bar` doesn't have a `baz`:
```nix
foo.bar.baz.qux or "fallback value"
```
