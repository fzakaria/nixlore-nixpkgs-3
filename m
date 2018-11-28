From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] palemoon: 27.9.4 -> 28.2.1
Date: Wed, 28 Nov 2018 04:44:43 +0000
Message-ID: <51161.c442318089@nixpkgs.nixlore.dev>
In-Reply-To: <51161@nixpkgs.nixlore.dev>
References: <51161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51161#issuecomment-442318089
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51161&attempt_id=e9591d0d-5912-496d-adef-bd7889cdefa1)

The following builds were skipped because they don't evaluate on x86_64-darwin: palemoon

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
