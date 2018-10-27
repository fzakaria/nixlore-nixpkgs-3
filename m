From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsaUtils: 1.1.6 -> 1.1.7
Date: Sat, 27 Oct 2018 11:22:28 +0000
Message-ID: <49237.c433612179@nixpkgs.nixlore.dev>
In-Reply-To: <49237@nixpkgs.nixlore.dev>
References: <49237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49237#issuecomment-433612179
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49237&attempt_id=7b1ca079-3418-4945-ba40-f78d34d63aba)

The following builds were skipped because they don't evaluate on x86_64-darwin: alsaUtils

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
