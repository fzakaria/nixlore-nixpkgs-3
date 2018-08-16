From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s6-linux-utils: 2.4.0.2 -> 2.5.0.0
Date: Thu, 16 Aug 2018 21:15:28 +0000
Message-ID: <45155.c413687137@nixpkgs.nixlore.dev>
In-Reply-To: <45155@nixpkgs.nixlore.dev>
References: <45155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45155#issuecomment-413687137
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45155&attempt_id=a6c952e0-b77b-4604-8310-81021bf45edd)

The following builds were skipped because they don't evaluate on x86_64-darwin: s6-linux-utils

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
