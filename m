From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qjackctl: 0.5.2 -> 0.5.3
Date: Wed, 08 Aug 2018 10:30:03 +0000
Message-ID: <44704.c411361096@nixpkgs.nixlore.dev>
In-Reply-To: <44704@nixpkgs.nixlore.dev>
References: <44704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44704#issuecomment-411361096
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44704&attempt_id=b57745a4-5e8a-4627-b8c2-ec25c1e50cbc)

The following builds were skipped because they don't evaluate on x86_64-darwin: qjackctl

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
