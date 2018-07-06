From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libndctl: fix build w/musl using patch from upstream
Date: Fri, 06 Jul 2018 03:30:11 +0000
Message-ID: <43095.c402915224@nixpkgs.nixlore.dev>
In-Reply-To: <43095@nixpkgs.nixlore.dev>
References: <43095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43095#issuecomment-402915224
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43095&attempt_id=765dc49f-0a64-41e1-9b13-499237b26dd2)

The following builds were skipped because they don't evaluate on x86_64-darwin: libndctl

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
