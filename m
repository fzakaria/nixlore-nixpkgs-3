From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: 2.3.1 -> 2.3.2
Date: Tue, 03 Jul 2018 21:00:30 +0000
Message-ID: <42941.c402290454@nixpkgs.nixlore.dev>
In-Reply-To: <42941@nixpkgs.nixlore.dev>
References: <42941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42941#issuecomment-402290454
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42941&attempt_id=a3146282-45e2-4a10-89eb-5ee0421c45b7)

The following builds were skipped because they don't evaluate on x86_64-darwin: xpra

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
