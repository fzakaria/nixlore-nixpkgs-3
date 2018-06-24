From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmraid: patch to fix users of dmraid when using musl
Date: Sun, 24 Jun 2018 02:09:29 +0000
Message-ID: <42470.c399723488@nixpkgs.nixlore.dev>
In-Reply-To: <42470@nixpkgs.nixlore.dev>
References: <42470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42470#issuecomment-399723488
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42470&attempt_id=b8257dd7-3863-4723-9eea-5bd8811fbe57)

The following builds were skipped because they don't evaluate on x86_64-darwin: dmraid

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
