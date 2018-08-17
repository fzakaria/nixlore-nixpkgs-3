From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] checkstyle: 8.11 -> 8.12
Date: Fri, 17 Aug 2018 12:58:26 +0000
Message-ID: <45254.c413857120@nixpkgs.nixlore.dev>
In-Reply-To: <45254@nixpkgs.nixlore.dev>
References: <45254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45254#issuecomment-413857120
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45254&attempt_id=69d82bb7-d71a-421b-b7ed-90e68fbe7f02)

The following builds were skipped because they don't evaluate on x86_64-darwin: checkstyle

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
