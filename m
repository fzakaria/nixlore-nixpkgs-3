From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z3: 4.8.1 -> 4.8.3
Date: Wed, 28 Nov 2018 04:21:44 +0000
Message-ID: <51162.c442314593@nixpkgs.nixlore.dev>
In-Reply-To: <51162@nixpkgs.nixlore.dev>
References: <51162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51162#issuecomment-442314593
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51162&attempt_id=6367ac8c-f570-4144-bd1a-3cc7834ad7c1)

The following builds were skipped because they don't evaluate on aarch64-linux: z3

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
