From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elisa: 0.2.80 -> 0.3.0
Date: Wed, 03 Oct 2018 22:24:27 +0000
Message-ID: <47823.c426823967@nixpkgs.nixlore.dev>
In-Reply-To: <47823@nixpkgs.nixlore.dev>
References: <47823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47823#issuecomment-426823967
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47823&attempt_id=d6e2df70-561f-47a4-9eef-4fb9605eee9c)

The following builds were skipped because they don't evaluate on x86_64-darwin: elisa

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
