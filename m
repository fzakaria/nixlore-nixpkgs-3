From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Helmfile updates (0.16.0 -> 0.19.0, use wrapProgram)
Date: Mon, 18 Jun 2018 20:40:39 +0000
Message-ID: <42099.c398188314@nixpkgs.nixlore.dev>
In-Reply-To: <42099@nixpkgs.nixlore.dev>
References: <42099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42099#issuecomment-398188314
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42099&attempt_id=fb3b2f36-e242-4679-8b48-3cae45bd1207)

The following builds were skipped because they don't evaluate on aarch64-linux: helmfile

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
