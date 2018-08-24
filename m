From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxc: 3.0.1 -> 3.0.2
Date: Fri, 24 Aug 2018 09:43:29 +0000
Message-ID: <45563.c415709305@nixpkgs.nixlore.dev>
In-Reply-To: <45563@nixpkgs.nixlore.dev>
References: <45563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45563#issuecomment-415709305
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45563&attempt_id=552e09a4-4b9a-42f4-a3bc-4fcbfb67cf34)

The following builds were skipped because they don't evaluate on x86_64-darwin: lxc

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
