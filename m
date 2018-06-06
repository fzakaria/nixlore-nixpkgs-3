From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix rWrapper on darwin
Date: Wed, 06 Jun 2018 22:07:50 +0000
Message-ID: <41606.c395229775@nixpkgs.nixlore.dev>
In-Reply-To: <41606@nixpkgs.nixlore.dev>
References: <41606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41606#issuecomment-395229775
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41606&attempt_id=01156651-0290-406e-9f7d-33f6a3e69f80)

The following builds were skipped because they don't evaluate on aarch64-linux: rWrapper

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
