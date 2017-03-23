From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infinite recursion when using allowUnfree
Date: Thu, 23 Mar 2017 21:55:08 +0000
Message-ID: <24251.c288872577@nixpkgs.nixlore.dev>
In-Reply-To: <24251@nixpkgs.nixlore.dev>
References: <24251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24251#issuecomment-288872577
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Potentially...

```nix
services.xserver.videoDrivers = lib.mkMerge ["nouveau"] (lib.mkIf config.nixpkgs.config.allowUnfree ["nvidia"]
```

Not sure though, haven't tested it.
