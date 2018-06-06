From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thermald: 1.7.1 -> 1.7.2
Date: Wed, 06 Jun 2018 00:34:32 +0000
Message-ID: <41512.c394902991@nixpkgs.nixlore.dev>
In-Reply-To: <41512@nixpkgs.nixlore.dev>
References: <41512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41512#issuecomment-394902991
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41512&attempt_id=4a0e22aa-81d6-46c4-82ac-1bfe8e456e0e)

The following builds were skipped because they don't evaluate on x86_64-darwin: thermald

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
