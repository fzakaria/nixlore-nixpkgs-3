From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: update to 69.0.3497.100 (and others), ran update.sh
Date: Fri, 28 Sep 2018 19:35:19 +0000
Message-ID: <47492.c425543376@nixpkgs.nixlore.dev>
In-Reply-To: <47492@nixpkgs.nixlore.dev>
References: <47492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47492#issuecomment-425543376
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47492&attempt_id=ffe92230-feb4-4050-81da-40aa9becd56c)

The following builds were skipped because they don't evaluate on x86_64-darwin: google-chrome, chromium

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
