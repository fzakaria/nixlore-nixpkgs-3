From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] http-prompt: 0.11.2 -> 1.0.0
Date: Mon, 19 Nov 2018 14:28:10 +0000
Message-ID: <50728.c439910775@nixpkgs.nixlore.dev>
In-Reply-To: <50728@nixpkgs.nixlore.dev>
References: <50728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50728#issuecomment-439910775
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50728&attempt_id=f8ebd7b2-3887-4e53-96ff-1a87167be980)

The following builds were skipped because they don't evaluate on x86_64-darwin: http-prompt

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
