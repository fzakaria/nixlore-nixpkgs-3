From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libunity: do not use alias in dependencies
Date: Tue, 07 Aug 2018 15:17:13 +0000
Message-ID: <44617.c411093769@nixpkgs.nixlore.dev>
In-Reply-To: <44617@nixpkgs.nixlore.dev>
References: <44617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44617#issuecomment-411093769
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44617&attempt_id=9f5d9ef2-80fd-4a05-af43-235f1b20bda6)

The following builds were skipped because they don't evaluate on x86_64-darwin: libunity

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
