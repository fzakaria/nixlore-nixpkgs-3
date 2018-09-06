From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v8_6_x: 6.2.414.27 -> 6.9.427.14
Date: Thu, 06 Sep 2018 08:18:09 +0000
Message-ID: <46113.c419007033@nixpkgs.nixlore.dev>
In-Reply-To: <46113@nixpkgs.nixlore.dev>
References: <46113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46113#issuecomment-419007033
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46113&attempt_id=8c404141-3c9f-4f7a-8adc-55ec80846e46)

The following builds were skipped because they don't evaluate on x86_64-darwin: v8_6_x

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
