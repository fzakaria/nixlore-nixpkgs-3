From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitkraken: 3.6.6 -> 4.0.1
Date: Thu, 16 Aug 2018 07:33:59 +0000
Message-ID: <45085.c413453638@nixpkgs.nixlore.dev>
In-Reply-To: <45085@nixpkgs.nixlore.dev>
References: <45085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45085#issuecomment-413453638
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45085&attempt_id=5a3e8ef7-4994-4279-8f3e-9840ffe71c23)

The following builds were skipped because they don't evaluate on x86_64-darwin: gitkraken

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
