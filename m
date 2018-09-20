From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse: 18.10.3 -> 18.12.17
Date: Thu, 20 Sep 2018 23:37:12 +0000
Message-ID: <47075.c423367605@nixpkgs.nixlore.dev>
In-Reply-To: <47075@nixpkgs.nixlore.dev>
References: <47075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47075#issuecomment-423367605
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47075&attempt_id=b58f4760-3b8a-42fc-9e81-f7d965c9c355)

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
