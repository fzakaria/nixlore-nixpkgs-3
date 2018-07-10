From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia: 0.6.2 -> 0.6.4
Date: Tue, 10 Jul 2018 16:19:38 +0000
Message-ID: <43291.c403882205@nixpkgs.nixlore.dev>
In-Reply-To: <43291@nixpkgs.nixlore.dev>
References: <43291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43291#issuecomment-403882205
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43291&attempt_id=2f3780cc-032d-4547-8cf8-9ff9fa930b25)

The following builds were skipped because they don't evaluate on aarch64-linux: julia

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
