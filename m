From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwps: 0.4.9 -> 0.4.10
Date: Sun, 19 Aug 2018 20:40:49 +0000
Message-ID: <44749.c414154315@nixpkgs.nixlore.dev>
In-Reply-To: <44749@nixpkgs.nixlore.dev>
References: <44749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44749#issuecomment-414154315
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44749&attempt_id=5cd47bb2-5329-4183-9294-c6bfcd1f2f85)

The following builds were skipped because they don't evaluate on x86_64-darwin: libwps

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
