From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asterisk: 14.6.1 -> 15.3.0, 13.17.1 -> 13.20.0
Date: Sun, 22 Apr 2018 01:45:56 +0000
Message-ID: <38889.c383348041@nixpkgs.nixlore.dev>
In-Reply-To: <38889@nixpkgs.nixlore.dev>
References: <38889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38889#issuecomment-383348041
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38889&attempt_id=29fd0491-89f9-455b-aab0-7ab573dd9088)

The following builds were skipped because they don't evaluate on x86_64-darwin: asterisk

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
