From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntp: 4.2.8p10 -> 4.2.8p11
Date: Thu, 17 May 2018 11:41:49 +0000
Message-ID: <40661.c389837728@nixpkgs.nixlore.dev>
In-Reply-To: <40661@nixpkgs.nixlore.dev>
References: <40661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40661#issuecomment-389837728
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40661&attempt_id=47b7abec-3a7b-433a-9b98-cf656af697c6)

The following builds were skipped because they don't evaluate on x86_64-darwin: ntp

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
