From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.09] pdns-recursor: 4.1.7 -> 4.1.8 (security)
Date: Tue, 27 Nov 2018 22:17:10 +0000
Message-ID: <51148.c442239012@nixpkgs.nixlore.dev>
In-Reply-To: <51148@nixpkgs.nixlore.dev>
References: <51148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51148#issuecomment-442239012
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51148&attempt_id=a33e6727-3e64-497c-b010-c6d93c9437a7)

The following builds were skipped because they don't evaluate on x86_64-darwin: pdns-recursor

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
