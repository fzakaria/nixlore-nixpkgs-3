From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmr-stak: 2.5.1 -> 2.5.2
Date: Thu, 08 Nov 2018 17:46:42 +0000
Message-ID: <49922.c437092671@nixpkgs.nixlore.dev>
In-Reply-To: <49922@nixpkgs.nixlore.dev>
References: <49922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49922#issuecomment-437092671
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49922&attempt_id=3ea77b6e-a21b-4391-97d1-194bb08086b9)

The following builds were skipped because they don't evaluate on x86_64-darwin: xmr-stak

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
