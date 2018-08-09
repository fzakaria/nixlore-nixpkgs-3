From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtrack: 2018.1.41051 -> 2018.2.42284
Date: Thu, 09 Aug 2018 19:01:29 +0000
Message-ID: <44823.c411862608@nixpkgs.nixlore.dev>
In-Reply-To: <44823@nixpkgs.nixlore.dev>
References: <44823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44823#issuecomment-411862608
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44823&attempt_id=bf59f8cc-56ea-480d-a394-c90a44658cf5)

The following builds were skipped because they don't evaluate on x86_64-darwin: youtrack

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
