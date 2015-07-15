From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix-prefetch-hg command does not work on darwin
Date: Wed, 15 Jul 2015 10:01:47 +0000
Message-ID: <8174.c121563528@nixpkgs.nixlore.dev>
In-Reply-To: <8174@nixpkgs.nixlore.dev>
References: <8174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8174#issuecomment-121563528
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found a workaround:

```
HGRCPATH=~/.hgrc nix-prefetch-hg
```

Although I think that it is better to craft a special `.hgrc` for this case which has only the fingerprint in it. I am afraid that otherwise some settings might influence the result and thus lead to an unexpected result.
