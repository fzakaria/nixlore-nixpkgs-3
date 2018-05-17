From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mongodb: 3.4.10 -> 4.0.12
Date: Thu, 17 May 2018 13:14:27 +0000
Message-ID: <40082.c389861799@nixpkgs.nixlore.dev>
In-Reply-To: <40082@nixpkgs.nixlore.dev>
References: <40082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40082#issuecomment-389861799
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40082&attempt_id=90de8b5f-32e0-4f56-8389-45f392736537)

The following builds were skipped because they don't evaluate on aarch64-linux: mongodb

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
