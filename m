From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 1password: 0.5.3 -> 0.5.4
Date: Sun, 04 Nov 2018 09:20:33 +0000
Message-ID: <49719.c435650935@nixpkgs.nixlore.dev>
In-Reply-To: <49719@nixpkgs.nixlore.dev>
References: <49719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49719#issuecomment-435650935
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49719&attempt_id=180614d7-cafd-4ba8-8f27-54167aad09ce)

The following builds were skipped because they don't evaluate on x86_64-linux: _1password

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
