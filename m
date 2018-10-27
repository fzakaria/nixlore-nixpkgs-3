From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openisns: 0.98 -> 0.99
Date: Sat, 27 Oct 2018 04:38:57 +0000
Message-ID: <49209.c433590217@nixpkgs.nixlore.dev>
In-Reply-To: <49209@nixpkgs.nixlore.dev>
References: <49209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49209#issuecomment-433590217
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49209&attempt_id=34f33247-ac50-4eea-8041-568e671a8d3d)

The following builds were skipped because they don't evaluate on x86_64-darwin: openisns

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
