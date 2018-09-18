From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] capnproto: 0.6.1 -> 0.7.0
Date: Tue, 18 Sep 2018 16:05:06 +0000
Message-ID: <46299.c422452928@nixpkgs.nixlore.dev>
In-Reply-To: <46299@nixpkgs.nixlore.dev>
References: <46299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46299#issuecomment-422452928
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46299&attempt_id=43ffd0e4-fbb2-4b00-9aa1-b0378af506df)

The following builds were skipped because they don't evaluate on x86_64-darwin: python27Packages.pycapnp, rr, clickhouse

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
