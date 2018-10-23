From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caps: 0.9.24 -> 0.9.26
Date: Tue, 23 Oct 2018 17:43:22 +0000
Message-ID: <48889.c432347848@nixpkgs.nixlore.dev>
In-Reply-To: <48889@nixpkgs.nixlore.dev>
References: <48889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48889#issuecomment-432347848
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48889&attempt_id=7165120b-8501-4a0f-b96b-4efc5d86e2dd)

The following builds were skipped because they don't evaluate on x86_64-darwin: caps

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
