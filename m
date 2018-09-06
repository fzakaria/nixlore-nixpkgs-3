From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smenu: 0.9.13 -> 0.9.14
Date: Thu, 06 Sep 2018 19:33:29 +0000
Message-ID: <46189.c419214978@nixpkgs.nixlore.dev>
In-Reply-To: <46189@nixpkgs.nixlore.dev>
References: <46189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46189#issuecomment-419214978
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46189&attempt_id=7a72ba43-704e-42f3-b762-17d83e7aab21)

The following builds were skipped because they don't evaluate on x86_64-darwin: smenu

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
