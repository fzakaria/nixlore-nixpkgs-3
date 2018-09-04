From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] puredata: 0.48-0 -> 0.48-2
Date: Tue, 04 Sep 2018 21:35:12 +0000
Message-ID: <46065.c418525847@nixpkgs.nixlore.dev>
In-Reply-To: <46065@nixpkgs.nixlore.dev>
References: <46065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46065#issuecomment-418525847
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46065&attempt_id=24584755-a180-4817-8a1a-e574da6cb588)

The following builds were skipped because they don't evaluate on x86_64-darwin: puredata

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
