From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] parity: 1.10.8 -> 1.11.8; parity-beta: init at 2.0.1
Date: Thu, 02 Aug 2018 18:24:05 +0000
Message-ID: <44170.c410022617@nixpkgs.nixlore.dev>
In-Reply-To: <44170@nixpkgs.nixlore.dev>
References: <44170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44170#issuecomment-410022617
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44170&attempt_id=b195ab0f-f1c9-417c-8b76-f0f4a9566378)

The following builds were skipped because they don't evaluate on x86_64-darwin: parity, parity-beta

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
