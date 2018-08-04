From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shotcut: 18.06.02 -> 18.08
Date: Sat, 04 Aug 2018 19:00:19 +0000
Message-ID: <44463.c410470633@nixpkgs.nixlore.dev>
In-Reply-To: <44463@nixpkgs.nixlore.dev>
References: <44463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44463#issuecomment-410470633
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44463&attempt_id=d0faf97f-8080-4e62-aa8a-9fd56c5b7f28)

The following builds were skipped because they don't evaluate on x86_64-darwin: shotcut

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
