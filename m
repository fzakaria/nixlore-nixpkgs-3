From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 0.56.12 -> 0.56.15 (70.0.3538.77 -> 70.0.3538.110)
Date: Thu, 29 Nov 2018 01:47:43 +0000
Message-ID: <51194.c442674931@nixpkgs.nixlore.dev>
In-Reply-To: <51194@nixpkgs.nixlore.dev>
References: <51194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51194#issuecomment-442674931
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51194&attempt_id=d5293338-132a-4a67-a1f4-3e32a151405a)

The following builds were skipped because they don't evaluate on x86_64-darwin: brave

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
