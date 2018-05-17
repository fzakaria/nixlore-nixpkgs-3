From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jhiccup: 2.0.8 -> 2.0.9
Date: Thu, 17 May 2018 13:58:02 +0000
Message-ID: <40671.c389875766@nixpkgs.nixlore.dev>
In-Reply-To: <40671@nixpkgs.nixlore.dev>
References: <40671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40671#issuecomment-389875766
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40671&attempt_id=9c30a3be-2ee1-4bbe-8807-f7802e55fb74)

The following builds were skipped because they don't evaluate on x86_64-darwin: jhiccup

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
