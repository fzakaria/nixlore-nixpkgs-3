From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma5: 5.13.0 -> 5.13.2
Date: Wed, 04 Jul 2018 16:19:54 +0000
Message-ID: <42768.c402520513@nixpkgs.nixlore.dev>
In-Reply-To: <42768@nixpkgs.nixlore.dev>
References: <42768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42768#issuecomment-402520513
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42768&attempt_id=c9978582-01ac-4af1-90b7-d631ef1f7359)

The following builds were skipped because they don't evaluate on x86_64-darwin: plasma-desktop, sddm-kcm

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
