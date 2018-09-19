From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.cohttp: 1.0.2 -> 1.1.1
Date: Wed, 19 Sep 2018 17:43:19 +0000
Message-ID: <46906.c422894938@nixpkgs.nixlore.dev>
In-Reply-To: <46906@nixpkgs.nixlore.dev>
References: <46906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46906#issuecomment-422894938
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46906&attempt_id=155488c5-744e-4777-8d5a-16e50fd13be6)

The following builds were skipped because they don't evaluate on aarch64-linux: ocamlPackages.git-unix

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
