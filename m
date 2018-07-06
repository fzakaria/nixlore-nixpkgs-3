From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Mint: 0.0.4 -> 0.1.0
Date: Fri, 06 Jul 2018 09:23:08 +0000
Message-ID: <43103.c402979800@nixpkgs.nixlore.dev>
In-Reply-To: <43103@nixpkgs.nixlore.dev>
References: <43103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43103#issuecomment-402979800
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43103&attempt_id=424fae2f-2646-4f6b-a011-1c0fd236a459)

The following builds were skipped because they don't evaluate on x86_64-darwin: mint

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
