From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.mlt: 6.8.0 -> 6.10.0
Date: Wed, 04 Jul 2018 04:09:38 +0000
Message-ID: <42976.c402357518@nixpkgs.nixlore.dev>
In-Reply-To: <42976@nixpkgs.nixlore.dev>
References: <42976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42976#issuecomment-402357518
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42976&attempt_id=2756934e-4e50-4bcc-b2f9-22e3185502dc)

The following builds were skipped because they don't evaluate on x86_64-darwin: libsForQt5.mlt

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
