From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flyway: 5.0.7 -> 5.1.1
Date: Thu, 31 May 2018 03:33:38 +0000
Message-ID: <41298.c393390874@nixpkgs.nixlore.dev>
In-Reply-To: <41298@nixpkgs.nixlore.dev>
References: <41298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41298#issuecomment-393390874
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41298&attempt_id=e8b74f0a-1686-47c3-837c-0f3e22fab943)

The following builds were skipped because they don't evaluate on aarch64-linux: flyway

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
