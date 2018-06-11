From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: fix truststore-from-env patch for jdk10
Date: Mon, 11 Jun 2018 02:22:54 +0000
Message-ID: <41776.c396105288@nixpkgs.nixlore.dev>
In-Reply-To: <41776@nixpkgs.nixlore.dev>
References: <41776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41776#issuecomment-396105288
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41776&attempt_id=a153c8ff-3631-4bde-aad5-a7d698d3658c)

The following builds were skipped because they don't evaluate on aarch64-linux: jdk10

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
