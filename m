From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwdata: 0.310 -> 0.311
Date: Wed, 11 Apr 2018 06:28:49 +0000
Message-ID: <38726.c380341940@nixpkgs.nixlore.dev>
In-Reply-To: <38726@nixpkgs.nixlore.dev>
References: <38726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38726#issuecomment-380341940
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38726&attempt_id=ab3a5fc7-92c1-45fe-b571-4fbd0187a303)

The following builds were skipped because they don't evaluate on x86_64-darwin: hwdata

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
