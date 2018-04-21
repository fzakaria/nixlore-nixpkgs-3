From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdf4store: mark as broken
Date: Sat, 21 Apr 2018 20:33:33 +0000
Message-ID: <39312.c383327703@nixpkgs.nixlore.dev>
In-Reply-To: <39312@nixpkgs.nixlore.dev>
References: <39312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39312#issuecomment-383327703
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39312&attempt_id=7b46229e-8d80-4088-a1fb-7e19986e9ca8)

The following builds were skipped because they don't evaluate on aarch64-linux: rdf4store

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
