From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma5: 5.13.4 -> 5.13.5
Date: Fri, 07 Sep 2018 20:34:21 +0000
Message-ID: <46335.c419558177@nixpkgs.nixlore.dev>
In-Reply-To: <46335@nixpkgs.nixlore.dev>
References: <46335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46335#issuecomment-419558177
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46335&attempt_id=0a7d59be-5e31-4439-82f9-ad99eda9d9f2)

The following builds were skipped because they don't evaluate on x86_64-darwin: plasma5

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
