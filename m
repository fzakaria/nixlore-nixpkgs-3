From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sixpair: init at 2007-04-18
Date: Thu, 05 Jul 2018 22:02:29 +0000
Message-ID: <43072.c402865995@nixpkgs.nixlore.dev>
In-Reply-To: <43072@nixpkgs.nixlore.dev>
References: <43072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43072#issuecomment-402865995
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43072&attempt_id=477c5c06-e0c3-48f9-9b66-0f3a659567b9)

The following builds were skipped because they don't evaluate on x86_64-darwin: sixpair

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
