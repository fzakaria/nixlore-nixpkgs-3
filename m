From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix-prefetch-hg command does not work on darwin
Date: Wed, 15 Jul 2015 09:19:39 +0000
Message-ID: <8174.c121544373@nixpkgs.nixlore.dev>
In-Reply-To: <8174@nixpkgs.nixlore.dev>
References: <8174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8174#issuecomment-121544373
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran into the same issue. Giving this a quick try. Found this in the wrapping script:

```
export HOME=:
```

This might make it difficult to use a setting from my ~/.hgrc, not sure yet though.
