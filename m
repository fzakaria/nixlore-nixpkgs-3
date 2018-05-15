From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] eclipse packages: 4.7.2 -> 4.7.3a
Date: Tue, 15 May 2018 16:05:32 +0000
Message-ID: <40526.c389222574@nixpkgs.nixlore.dev>
In-Reply-To: <40526@nixpkgs.nixlore.dev>
References: <40526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40526#issuecomment-389222574
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40526&attempt_id=9cd85c1e-03ec-4668-bb3a-5b855c5e23ac)

The following builds were skipped because they don't evaluate on aarch64-linux: eclipses.eclipse-sdk, eclipses.eclipse-platform

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
