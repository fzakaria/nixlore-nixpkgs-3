From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] efibootmgr: 16 -> 17
Date: Sun, 12 Aug 2018 08:02:27 +0000
Message-ID: <44927.c412325943@nixpkgs.nixlore.dev>
In-Reply-To: <44927@nixpkgs.nixlore.dev>
References: <44927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44927#issuecomment-412325943
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44927&attempt_id=54c81f9d-5570-45b9-b8cc-5562481d4788)

The following builds were skipped because they don't evaluate on x86_64-darwin: efibootmgr

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
