From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update bitwig studio to 2.3.5
Date: Tue, 07 Aug 2018 05:46:05 +0000
Message-ID: <44579.c410940391@nixpkgs.nixlore.dev>
In-Reply-To: <44579@nixpkgs.nixlore.dev>
References: <44579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44579#issuecomment-410940391
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44579&attempt_id=13a9bdbf-5e56-41d5-b102-7df38585db19)

The following builds were skipped because they don't evaluate on x86_64-darwin: bitwig-studio

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
