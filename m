From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan: 5.6.2 -> 5.6.3
Date: Wed, 30 May 2018 00:32:41 +0000
Message-ID: <41237.c392992387@nixpkgs.nixlore.dev>
In-Reply-To: <41237@nixpkgs.nixlore.dev>
References: <41237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41237#issuecomment-392992387
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41237&attempt_id=843a6bf8-01ed-4fd7-a311-2e5f09a8f72f)

The following builds were skipped because they don't evaluate on x86_64-darwin: strongswan

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
