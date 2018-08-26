From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano-wallet: 14.2 -> 15.2
Date: Sun, 26 Aug 2018 18:17:48 +0000
Message-ID: <45651.c416058105@nixpkgs.nixlore.dev>
In-Reply-To: <45651@nixpkgs.nixlore.dev>
References: <45651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45651#issuecomment-416058105
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45651&attempt_id=8e48b210-13e3-4438-9789-7fceb120158c)

The following builds were skipped because they don't evaluate on x86_64-darwin: nano-wallet

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
