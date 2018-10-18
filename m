From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] why3: 1.0.0 -> 1.1.0
Date: Thu, 18 Oct 2018 06:15:09 +0000
Message-ID: <48653.c430887808@nixpkgs.nixlore.dev>
In-Reply-To: <48653@nixpkgs.nixlore.dev>
References: <48653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48653#issuecomment-430887808
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48653&attempt_id=df29184e-b7fe-4f5d-8bb0-4b41f99fa215)

The following builds were skipped because they don't evaluate on x86_64-darwin: framac

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
