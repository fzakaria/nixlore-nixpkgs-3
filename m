From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backports: onboard: fix missing typelibs
Date: Sat, 28 Jul 2018 04:31:23 +0000
Message-ID: <44169.c408581853@nixpkgs.nixlore.dev>
In-Reply-To: <44169@nixpkgs.nixlore.dev>
References: <44169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44169#issuecomment-408581853
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44169&attempt_id=b47a439c-a56a-4cee-81be-cc72e3f478c1)

The following builds were skipped because they don't evaluate on x86_64-darwin: onboard

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
