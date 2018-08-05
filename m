From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] citrix_receiver: allow custom certs and hooks for the installation
Date: Sun, 05 Aug 2018 22:50:47 +0000
Message-ID: <44522.c410554292@nixpkgs.nixlore.dev>
In-Reply-To: <44522@nixpkgs.nixlore.dev>
References: <44522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44522#issuecomment-410554292
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44522&attempt_id=0fa336fc-996f-456c-b580-15b07429acd1)

The following builds were skipped because they don't evaluate on aarch64-linux: citrix_receiver

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
