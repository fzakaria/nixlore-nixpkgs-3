From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libre: 0.5.8 -> 0.5.9
Date: Thu, 20 Sep 2018 15:57:06 +0000
Message-ID: <47002.c423237141@nixpkgs.nixlore.dev>
In-Reply-To: <47002@nixpkgs.nixlore.dev>
References: <47002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47002#issuecomment-423237141
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47002&attempt_id=ead398c7-d13d-43dc-9371-3417af53e7d4)

The following builds were skipped because they don't evaluate on x86_64-darwin: libre

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
