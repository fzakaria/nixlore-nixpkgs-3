From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfr: 0_125 -> 0.128
Date: Mon, 07 May 2018 13:38:05 +0000
Message-ID: <40125.c387067334@nixpkgs.nixlore.dev>
In-Reply-To: <40125@nixpkgs.nixlore.dev>
References: <40125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40125#issuecomment-387067334
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40125&attempt_id=d178e523-78af-468d-b099-8d9fe165faa9)

The following builds were skipped because they don't evaluate on aarch64-linux: cfr

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
