From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raxml: 8.2.11 -> 8.2.12
Date: Thu, 14 Jun 2018 05:39:40 +0000
Message-ID: <41964.c397177120@nixpkgs.nixlore.dev>
In-Reply-To: <41964@nixpkgs.nixlore.dev>
References: <41964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41964#issuecomment-397177120
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41964&attempt_id=003445d8-3263-4f21-a69a-60b35b663d1c)

The following builds were skipped because they don't evaluate on x86_64-darwin: raxml

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
