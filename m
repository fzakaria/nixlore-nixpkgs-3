From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] zathura: update
Date: Wed, 11 Apr 2018 23:15:52 +0000
Message-ID: <37932.c380624768@nixpkgs.nixlore.dev>
In-Reply-To: <37932@nixpkgs.nixlore.dev>
References: <37932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37932#issuecomment-380624768
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37932&attempt_id=4e3bd2fe-cfb6-4df8-bba7-a92d92a7ba1d)

The following builds were skipped because they don't evaluate on x86_64-darwin: zathura

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
