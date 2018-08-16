From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xscreensaver: 5.39 -> 5.40
Date: Thu, 16 Aug 2018 18:35:28 +0000
Message-ID: <45128.c413643482@nixpkgs.nixlore.dev>
In-Reply-To: <45128@nixpkgs.nixlore.dev>
References: <45128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45128#issuecomment-413643482
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45128&attempt_id=b8cd728d-0fab-4e81-b81b-068f6ff3e20a)

The following builds were skipped because they don't evaluate on x86_64-darwin: xscreensaver

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
