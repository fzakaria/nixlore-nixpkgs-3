From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] psmisc: 23.1 -> 23.2
Date: Wed, 26 Sep 2018 13:49:23 +0000
Message-ID: <46977.c424722238@nixpkgs.nixlore.dev>
In-Reply-To: <46977@nixpkgs.nixlore.dev>
References: <46977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46977#issuecomment-424722238
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46977&attempt_id=5bfc3ed6-b36f-43ab-bee5-e52d76f27d35)

The following builds were skipped because they don't evaluate on x86_64-darwin: psmisc

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
