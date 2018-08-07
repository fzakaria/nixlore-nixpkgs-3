From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Palemoon: 27.9.2 -> 27.9.4
Date: Tue, 07 Aug 2018 21:06:38 +0000
Message-ID: <44502.c411202618@nixpkgs.nixlore.dev>
In-Reply-To: <44502@nixpkgs.nixlore.dev>
References: <44502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44502#issuecomment-411202618
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44502&attempt_id=139ebf4d-c90a-4125-a4e5-f03dd129da83)

The following builds were skipped because they don't evaluate on x86_64-darwin: palemoon

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
