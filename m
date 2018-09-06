From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosegarden: 17.12.1 -> 18.06
Date: Thu, 06 Sep 2018 19:22:22 +0000
Message-ID: <46188.c419211782@nixpkgs.nixlore.dev>
In-Reply-To: <46188@nixpkgs.nixlore.dev>
References: <46188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46188#issuecomment-419211782
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46188&attempt_id=95a8b169-de6e-4788-b47a-015dbc6e0b1f)

The following builds were skipped because they don't evaluate on x86_64-darwin: rosegarden

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
