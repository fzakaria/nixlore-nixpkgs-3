From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matcha: 2018-10-30 -> 2018-11-12
Date: Mon, 12 Nov 2018 11:39:32 +0000
Message-ID: <50265.c437849386@nixpkgs.nixlore.dev>
In-Reply-To: <50265@nixpkgs.nixlore.dev>
References: <50265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50265#issuecomment-437849386
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50265&attempt_id=86f137c4-c019-41f7-8e29-861ce04b9e2e)

The following builds were skipped because they don't evaluate on x86_64-darwin: matcha

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
