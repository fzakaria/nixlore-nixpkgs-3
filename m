From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: 1.1.456 -> 1.1.463
Date: Mon, 29 Oct 2018 18:29:03 +0000
Message-ID: <49397.c434027148@nixpkgs.nixlore.dev>
In-Reply-To: <49397@nixpkgs.nixlore.dev>
References: <49397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49397#issuecomment-434027148
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49397&attempt_id=32944170-cd56-4cc9-8c67-6b1e6df6b478)

The following builds were skipped because they don't evaluate on aarch64-linux: rstudio

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
