From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.09] backport trezord: 2.0.19 -> 2.0.24
Date: Wed, 07 Nov 2018 09:45:57 +0000
Message-ID: <49832.c436565551@nixpkgs.nixlore.dev>
In-Reply-To: <49832@nixpkgs.nixlore.dev>
References: <49832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49832#issuecomment-436565551
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49832&attempt_id=7a6ba87c-d90e-4b3b-a827-a61cd7eee079)

The following builds were skipped because they don't evaluate on x86_64-darwin: trezord

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
