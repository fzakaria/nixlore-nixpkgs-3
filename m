From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rambox: 0.5.13 -> 0.5.17
Date: Sun, 10 Jun 2018 03:00:16 +0000
Message-ID: <41777.c396016106@nixpkgs.nixlore.dev>
In-Reply-To: <41777@nixpkgs.nixlore.dev>
References: <41777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41777#issuecomment-396016106
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41777&attempt_id=76ff603f-542a-47bf-8acd-92dac6710dce)

The following builds were skipped because they don't evaluate on aarch64-linux: rambox

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
