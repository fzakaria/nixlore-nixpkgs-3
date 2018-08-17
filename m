From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frostwire-bin: 6.7.0 -> 6.7.1
Date: Fri, 17 Aug 2018 10:21:43 +0000
Message-ID: <45232.c413823377@nixpkgs.nixlore.dev>
In-Reply-To: <45232@nixpkgs.nixlore.dev>
References: <45232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45232#issuecomment-413823377
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45232&attempt_id=1d67fe89-12df-4201-9d3f-96e23af94733)

The following builds were skipped because they don't evaluate on aarch64-linux: frostwire-bin

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
