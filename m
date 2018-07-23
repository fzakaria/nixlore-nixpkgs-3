From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refind: 0.11.2 -> 0.11.3
Date: Mon, 23 Jul 2018 05:01:35 +0000
Message-ID: <43996.c406939815@nixpkgs.nixlore.dev>
In-Reply-To: <43996@nixpkgs.nixlore.dev>
References: <43996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43996#issuecomment-406939815
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43996&attempt_id=75b0d9d9-3606-4274-8137-56b1fb1f8de8)

The following builds were skipped because they don't evaluate on x86_64-darwin: refind

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
