From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tootle: 0.1.5 -> 0.2.0
Date: Sat, 03 Nov 2018 02:20:59 +0000
Message-ID: <49665.c435553268@nixpkgs.nixlore.dev>
In-Reply-To: <49665@nixpkgs.nixlore.dev>
References: <49665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49665#issuecomment-435553268
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49665&attempt_id=4d09bc8e-704f-417d-baee-1e5c066e4cc9)

The following builds were skipped because they don't evaluate on x86_64-darwin: tootle

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
