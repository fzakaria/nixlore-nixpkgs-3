From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helm: 2.9.0 -> 2.9.1
Date: Sun, 17 Jun 2018 19:29:52 +0000
Message-ID: <42113.c397900837@nixpkgs.nixlore.dev>
In-Reply-To: <42113@nixpkgs.nixlore.dev>
References: <42113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42113#issuecomment-397900837
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42113&attempt_id=b5f76095-1ec0-4459-82bf-1fba8475637a)

The following builds were skipped because they don't evaluate on aarch64-linux: kubernetes-helm

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
