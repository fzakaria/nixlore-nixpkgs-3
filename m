From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-cola: 3.0 -> 3.1
Date: Mon, 30 Apr 2018 23:21:18 +0000
Message-ID: <39769.c385557286@nixpkgs.nixlore.dev>
In-Reply-To: <39769@nixpkgs.nixlore.dev>
References: <39769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39769#issuecomment-385557286
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39769&attempt_id=92aa6e5b-846e-4b5a-a374-732d0ec12dbe)

The following builds were skipped because they don't evaluate on x86_64-darwin: git-cola

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
