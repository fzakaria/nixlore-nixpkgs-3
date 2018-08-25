From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse: 18.5.1 -> 18.10.3
Date: Sat, 25 Aug 2018 22:20:01 +0000
Message-ID: <45585.c416000180@nixpkgs.nixlore.dev>
In-Reply-To: <45585@nixpkgs.nixlore.dev>
References: <45585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45585#issuecomment-416000180
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45585&attempt_id=8ab1c36b-4374-49e8-b3e9-b8c21cf18810)

The following builds were skipped because they don't evaluate on x86_64-darwin: clickhouse

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
