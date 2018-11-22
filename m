From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] processing3: update the hash of the reference
Date: Thu, 22 Nov 2018 01:01:03 +0000
Message-ID: <50638.c440873449@nixpkgs.nixlore.dev>
In-Reply-To: <50638@nixpkgs.nixlore.dev>
References: <50638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50638#issuecomment-440873449
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50638&attempt_id=ac7c049c-45fa-484d-95d6-91b607d4b385)

The following builds were skipped because they don't evaluate on aarch64-linux: processing

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
