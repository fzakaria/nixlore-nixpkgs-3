From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita: 4.1.3 -> 4.1.5
Date: Sat, 27 Oct 2018 16:16:16 +0000
Message-ID: <49276.c433633964@nixpkgs.nixlore.dev>
In-Reply-To: <49276@nixpkgs.nixlore.dev>
References: <49276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49276#issuecomment-433633964
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49276&attempt_id=dd80f40b-d4b1-4b93-ac9d-b0012ce12c4f)

The following builds were skipped because they don't evaluate on x86_64-darwin: krita

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
