From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libinput: 1.11.3 -> 1.12.0
Date: Fri, 21 Sep 2018 15:55:42 +0000
Message-ID: <47119.c423583774@nixpkgs.nixlore.dev>
In-Reply-To: <47119@nixpkgs.nixlore.dev>
References: <47119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47119#issuecomment-423583774
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47119&attempt_id=eb1672bc-da38-421d-b7ce-2259abdcd0fd)

The following builds were skipped because they don't evaluate on x86_64-darwin: libinput

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
