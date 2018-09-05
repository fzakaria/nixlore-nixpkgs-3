From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] solarus[-quest-editor]: 1.4.5 -> 1.5.3
Date: Wed, 05 Sep 2018 02:20:08 +0000
Message-ID: <46081.c418577769@nixpkgs.nixlore.dev>
In-Reply-To: <46081@nixpkgs.nixlore.dev>
References: <46081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46081#issuecomment-418577769
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46081&attempt_id=24017a98-5f65-4d87-ae84-c7373f24b0fb)

The following builds were skipped because they don't evaluate on x86_64-darwin: solarus, solarus-quest-editor

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
