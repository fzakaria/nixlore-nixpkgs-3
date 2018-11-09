From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlterm: 3.8.6 -> 3.8.7
Date: Fri, 09 Nov 2018 19:16:43 +0000
Message-ID: <50053.c437465531@nixpkgs.nixlore.dev>
In-Reply-To: <50053@nixpkgs.nixlore.dev>
References: <50053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50053#issuecomment-437465531
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50053&attempt_id=620b1ed1-1f13-4527-9365-6c35f2a0643d)

The following builds were skipped because they don't evaluate on x86_64-darwin: mlterm

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
