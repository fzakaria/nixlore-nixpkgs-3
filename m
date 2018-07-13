From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mytetra: 1.42.2 -> 1.43.27
Date: Fri, 13 Jul 2018 06:57:56 +0000
Message-ID: <43462.c404744346@nixpkgs.nixlore.dev>
In-Reply-To: <43462@nixpkgs.nixlore.dev>
References: <43462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43462#issuecomment-404744346
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43462&attempt_id=e888cb25-fca3-42f6-bf17-cfdb8da66592)

The following builds were skipped because they don't evaluate on x86_64-darwin: mytetra

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
