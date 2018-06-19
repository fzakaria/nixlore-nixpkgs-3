From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smemstat: 0.01.18 -> 0.02.00
Date: Tue, 19 Jun 2018 06:09:38 +0000
Message-ID: <42208.c398285216@nixpkgs.nixlore.dev>
In-Reply-To: <42208@nixpkgs.nixlore.dev>
References: <42208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42208#issuecomment-398285216
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42208&attempt_id=5f69f44b-809e-404d-ab98-2e77e4d92244)

The following builds were skipped because they don't evaluate on x86_64-darwin: smemstat

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
