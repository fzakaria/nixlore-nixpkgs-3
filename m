From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shards: 0.8.0 -> 0.8.1
Date: Sat, 23 Jun 2018 16:58:32 +0000
Message-ID: <42444.c399693040@nixpkgs.nixlore.dev>
In-Reply-To: <42444@nixpkgs.nixlore.dev>
References: <42444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42444#issuecomment-399693040
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42444&attempt_id=89b8a927-bfce-4782-a780-05798020ce8c)

The following builds were skipped because they don't evaluate on aarch64-linux: shards

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
