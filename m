From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cava: 0.6.0 -> 0.6.1
Date: Fri, 11 May 2018 16:52:42 +0000
Message-ID: <40372.c388421462@nixpkgs.nixlore.dev>
In-Reply-To: <40372@nixpkgs.nixlore.dev>
References: <40372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40372#issuecomment-388421462
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40372&attempt_id=02b0812c-2371-4623-92b1-86a8a26c326c)

The following builds were skipped because they don't evaluate on x86_64-darwin: cava

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
