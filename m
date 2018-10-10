From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liquidsoap: 1.1.1 -> 1.3.4
Date: Wed, 10 Oct 2018 20:51:58 +0000
Message-ID: <48038.c428727353@nixpkgs.nixlore.dev>
In-Reply-To: <48038@nixpkgs.nixlore.dev>
References: <48038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48038#issuecomment-428727353
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48038&attempt_id=1916e77d-5d10-438b-b2dd-c854f12dc686)

The following builds were skipped because they don't evaluate on x86_64-darwin: liquidsoap

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
