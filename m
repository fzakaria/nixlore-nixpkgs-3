From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add some substitutions for the ip calls in ManagedRoutes. Fixes #45022
Date: Tue, 21 Aug 2018 12:33:26 +0000
Message-ID: <45391.c414657770@nixpkgs.nixlore.dev>
In-Reply-To: <45391@nixpkgs.nixlore.dev>
References: <45391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45391#issuecomment-414657770
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45391&attempt_id=e37244cb-12f0-4bbd-a59e-7f63768f41b1)

The following builds were skipped because they don't evaluate on x86_64-darwin: zerotierone

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
