From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flacon: 4.0.0 -> 4.1.0
Date: Fri, 20 Apr 2018 13:01:07 +0000
Message-ID: <39240.c383088343@nixpkgs.nixlore.dev>
In-Reply-To: <39240@nixpkgs.nixlore.dev>
References: <39240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39240#issuecomment-383088343
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39240&attempt_id=8b33a5a4-42e0-4a30-b56e-1e33dda5433b)

The following builds were skipped because they don't evaluate on x86_64-darwin: flacon

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
