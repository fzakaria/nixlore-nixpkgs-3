From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xawtv: 3.104 -> 3.105
Date: Sat, 23 Jun 2018 17:38:47 +0000
Message-ID: <42440.c399696031@nixpkgs.nixlore.dev>
In-Reply-To: <42440@nixpkgs.nixlore.dev>
References: <42440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42440#issuecomment-399696031
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42440&attempt_id=5504f2ec-86b8-46d0-bf73-b3faf080a7d8)

The following builds were skipped because they don't evaluate on x86_64-darwin: xawtv

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
