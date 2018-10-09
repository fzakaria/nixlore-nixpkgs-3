From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] helix-cli: init at 2018.1.1705517
Date: Tue, 09 Oct 2018 05:11:49 +0000
Message-ID: <48091.c428061996@nixpkgs.nixlore.dev>
In-Reply-To: <48091@nixpkgs.nixlore.dev>
References: <48091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48091#issuecomment-428061996
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48091&attempt_id=ebe02f13-4308-4368-9109-6d54debfb316)

The following builds were skipped because they don't evaluate on x86_64-linux: helix-cli

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
