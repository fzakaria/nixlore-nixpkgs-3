From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lilv: 0.24.2 -> 0.24.4
Date: Wed, 08 Aug 2018 19:36:04 +0000
Message-ID: <44743.c411526162@nixpkgs.nixlore.dev>
In-Reply-To: <44743@nixpkgs.nixlore.dev>
References: <44743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44743#issuecomment-411526162
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44743&attempt_id=b2142a17-a779-403d-b661-fe687f3e87ac)

The following builds were skipped because they don't evaluate on x86_64-darwin: lilv

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
