From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libraw: 0.18.7 -> 0.18.11 [18.03]
Date: Sat, 12 May 2018 14:01:47 +0000
Message-ID: <40402.c388557315@nixpkgs.nixlore.dev>
In-Reply-To: <40402@nixpkgs.nixlore.dev>
References: <40402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40402#issuecomment-388557315
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40402&attempt_id=496cff9c-4b6f-40e2-95d2-4eb44f80b7e2)

The following builds were skipped because they don't evaluate on x86_64-darwin: shotwell

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
