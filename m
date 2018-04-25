From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.8.2 -> 0.9.0
Date: Wed, 25 Apr 2018 21:30:19 +0000
Message-ID: <39489.c384440587@nixpkgs.nixlore.dev>
In-Reply-To: <39489@nixpkgs.nixlore.dev>
References: <39489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39489#issuecomment-384440587
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39489&attempt_id=9111c4cd-4cba-4db6-a374-c8d83e5b8848)

The following builds were skipped because they don't evaluate on x86_64-darwin: kitty

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
