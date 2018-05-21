From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heaptrack: 2018-01-28 -> 1.1.0
Date: Mon, 21 May 2018 21:27:58 +0000
Message-ID: <40894.c390788388@nixpkgs.nixlore.dev>
In-Reply-To: <40894@nixpkgs.nixlore.dev>
References: <40894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40894#issuecomment-390788388
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40894&attempt_id=23b89492-a8d2-46bc-9099-e7ff8a3108c4)

The following builds were skipped because they don't evaluate on x86_64-darwin: heaptrack

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
