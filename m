From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysstat: 11.7.4 -> 12.0.1
Date: Wed, 08 Aug 2018 04:42:44 +0000
Message-ID: <44667.c411283209@nixpkgs.nixlore.dev>
In-Reply-To: <44667@nixpkgs.nixlore.dev>
References: <44667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44667#issuecomment-411283209
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44667&attempt_id=16de8a7d-84f6-4383-a7b0-8db781673817)

The following builds were skipped because they don't evaluate on x86_64-darwin: sysstat

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
