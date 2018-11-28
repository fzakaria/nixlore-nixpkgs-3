From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc: adapt postInstall hook to embedded-data-files build
Date: Wed, 28 Nov 2018 12:51:08 +0000
Message-ID: <51177.c442435962@nixpkgs.nixlore.dev>
In-Reply-To: <51177@nixpkgs.nixlore.dev>
References: <51177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51177#issuecomment-442435962
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51177&attempt_id=62309f42-c914-4f0b-a072-a53cbb965bed)

The following builds were skipped because they don't evaluate on aarch64-linux: pandoc

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
