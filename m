From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: 4.1 -> 4.1.3
Date: Thu, 30 Aug 2018 11:49:06 +0000
Message-ID: <45777.c417291276@nixpkgs.nixlore.dev>
In-Reply-To: <45777@nixpkgs.nixlore.dev>
References: <45777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45777#issuecomment-417291276
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45777&attempt_id=fc12e273-551c-4fcb-bac4-80b97395ae13)

The following builds were skipped because they don't evaluate on x86_64-darwin: swift

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
