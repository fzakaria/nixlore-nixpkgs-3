From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hylafaxplus: 5.6.0 -> 5.6.1
Date: Thu, 20 Sep 2018 19:57:56 +0000
Message-ID: <47045.c423312809@nixpkgs.nixlore.dev>
In-Reply-To: <47045@nixpkgs.nixlore.dev>
References: <47045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47045#issuecomment-423312809
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47045&attempt_id=d3694e5b-e8e8-446b-814e-863bf1e6691f)

The following builds were skipped because they don't evaluate on x86_64-darwin: hylafaxplus

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
