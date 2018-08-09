From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cadvisor: 0.29.1 -> 0.30.2
Date: Thu, 09 Aug 2018 02:40:54 +0000
Message-ID: <44797.c411618396@nixpkgs.nixlore.dev>
In-Reply-To: <44797@nixpkgs.nixlore.dev>
References: <44797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44797#issuecomment-411618396
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44797&attempt_id=493661cf-e68f-444f-a5c7-8cf89a5ab462)

The following builds were skipped because they don't evaluate on x86_64-darwin: cadvisor

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
