From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compcert: 3.3 -> 3.4
Date: Mon, 17 Sep 2018 20:15:31 +0000
Message-ID: <46794.c422155006@nixpkgs.nixlore.dev>
In-Reply-To: <46794@nixpkgs.nixlore.dev>
References: <46794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46794#issuecomment-422155006
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46794&attempt_id=3d1c382b-0f28-445e-810d-97bf31c41aab)

The following builds were skipped because they don't evaluate on x86_64-linux: compcert

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
