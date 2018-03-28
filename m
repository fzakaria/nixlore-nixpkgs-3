From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] saga: 6.2.0 -> 6.3.0
Date: Wed, 28 Mar 2018 06:43:33 +0000
Message-ID: <37966.c376779204@nixpkgs.nixlore.dev>
In-Reply-To: <37966@nixpkgs.nixlore.dev>
References: <37966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37966#issuecomment-376779204
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37966&attempt_id=a70e894e-a572-45ce-96c0-0cf02f82aab0)

The following builds were skipped because they don't evaluate on aarch64-linux: saga

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
