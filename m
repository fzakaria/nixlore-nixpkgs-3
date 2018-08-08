From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal: 0.11 -> 0.99
Date: Wed, 08 Aug 2018 04:04:06 +0000
Message-ID: <44663.c411277681@nixpkgs.nixlore.dev>
In-Reply-To: <44663@nixpkgs.nixlore.dev>
References: <44663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44663#issuecomment-411277681
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44663&attempt_id=b528a16f-cc3a-43df-8d1b-e05e44e61c59)

The following builds were skipped because they don't evaluate on x86_64-darwin: xdg-desktop-portal

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
