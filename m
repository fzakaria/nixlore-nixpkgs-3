From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] japa: 0.8.4 -> 0.9.2
Date: Fri, 07 Sep 2018 03:02:32 +0000
Message-ID: <46266.c419306922@nixpkgs.nixlore.dev>
In-Reply-To: <46266@nixpkgs.nixlore.dev>
References: <46266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46266#issuecomment-419306922
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46266&attempt_id=1b1d2e7f-0c6b-4101-b211-f5bf4017abc1)

The following builds were skipped because they don't evaluate on x86_64-darwin: japa

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
