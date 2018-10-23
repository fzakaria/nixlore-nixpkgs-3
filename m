From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] star: 2.6.1a -> 2.6.1c
Date: Tue, 23 Oct 2018 16:03:51 +0000
Message-ID: <48894.c432310690@nixpkgs.nixlore.dev>
In-Reply-To: <48894@nixpkgs.nixlore.dev>
References: <48894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48894#issuecomment-432310690
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48894&attempt_id=869f9297-90fc-4aad-9108-4b0a1d63b3aa)

The following builds were skipped because they don't evaluate on x86_64-darwin: star

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
