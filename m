From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infiniband-diags: 2.0.0 -> 2.1.0
Date: Fri, 17 Aug 2018 08:02:19 +0000
Message-ID: <45210.c413789680@nixpkgs.nixlore.dev>
In-Reply-To: <45210@nixpkgs.nixlore.dev>
References: <45210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45210#issuecomment-413789680
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45210&attempt_id=93f92b66-4731-43e9-91ba-94188472a3a5)

The following builds were skipped because they don't evaluate on aarch64-linux: infiniband-diags

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
