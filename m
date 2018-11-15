From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umlet: 14.2 -> 14.3
Date: Thu, 15 Nov 2018 10:07:57 +0000
Message-ID: <50391.c438986825@nixpkgs.nixlore.dev>
In-Reply-To: <50391@nixpkgs.nixlore.dev>
References: <50391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50391#issuecomment-438986825
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50391&attempt_id=793da874-c914-465d-8231-91d104db525f)

The following builds were skipped because they don't evaluate on aarch64-linux: umlet

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
