From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.uranium: 3.2.1 -> 3.3.0
Date: Thu, 17 May 2018 06:47:21 +0000
Message-ID: <40633.c389762644@nixpkgs.nixlore.dev>
In-Reply-To: <40633@nixpkgs.nixlore.dev>
References: <40633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40633#issuecomment-389762644
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40633&attempt_id=a90bbbfc-6775-4ae4-a2e9-722d85427161)

The following builds were skipped because they don't evaluate on x86_64-darwin: python36Packages.uranium

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
