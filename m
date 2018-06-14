From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlterm: 3.8.4 -> 3.8.6
Date: Thu, 14 Jun 2018 11:10:11 +0000
Message-ID: <41993.c397257989@nixpkgs.nixlore.dev>
In-Reply-To: <41993@nixpkgs.nixlore.dev>
References: <41993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41993#issuecomment-397257989
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41993&attempt_id=36891d69-4da5-4576-9a92-92fa9e9abec2)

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
