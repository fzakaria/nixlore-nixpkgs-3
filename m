From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpsprune: 18.6 -> 19
Date: Thu, 17 May 2018 13:37:59 +0000
Message-ID: <40668.c389869067@nixpkgs.nixlore.dev>
In-Reply-To: <40668@nixpkgs.nixlore.dev>
References: <40668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40668#issuecomment-389869067
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40668&attempt_id=51179199-3774-4df8-81d7-f5b87a833281)

The following builds were skipped because they don't evaluate on aarch64-linux: gpsprune

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
