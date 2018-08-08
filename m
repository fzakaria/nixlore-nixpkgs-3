From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsyncd: 2.2.2 -> 2.2.3
Date: Wed, 08 Aug 2018 22:38:17 +0000
Message-ID: <44770.c411575916@nixpkgs.nixlore.dev>
In-Reply-To: <44770@nixpkgs.nixlore.dev>
References: <44770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44770#issuecomment-411575916
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44770&attempt_id=ce6765f6-1037-4e77-9871-80c369b3314a)

The following builds were skipped because they don't evaluate on x86_64-darwin: lsyncd

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
