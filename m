From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbatticon: 1.6.7 -> 1.6.8
Date: Wed, 11 Apr 2018 10:02:51 +0000
Message-ID: <38747.c380398230@nixpkgs.nixlore.dev>
In-Reply-To: <38747@nixpkgs.nixlore.dev>
References: <38747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38747#issuecomment-380398230
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38747&attempt_id=8c95cb25-f27b-4482-8f43-1d4b6dc427e9)

The following builds were skipped because they don't evaluate on x86_64-darwin: cbatticon

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
