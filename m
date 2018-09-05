From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 1.4.1 -> 1.4.2
Date: Wed, 05 Sep 2018 14:27:41 +0000
Message-ID: <46096.c418751275@nixpkgs.nixlore.dev>
In-Reply-To: <46096@nixpkgs.nixlore.dev>
References: <46096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46096#issuecomment-418751275
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46096&attempt_id=75bd1744-857a-43d7-9fa8-48f35a3d1982)

The following builds were skipped because they don't evaluate on x86_64-darwin: qutebrowser

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
