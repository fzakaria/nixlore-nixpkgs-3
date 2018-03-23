From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: 1.14.0 -> 1.14.92
Date: Fri, 23 Mar 2018 16:05:13 +0000
Message-ID: <37687.c375715389@nixpkgs.nixlore.dev>
In-Reply-To: <37687@nixpkgs.nixlore.dev>
References: <37687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37687#issuecomment-375715389
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37687&attempt_id=1d31ccb8-7008-40e5-a411-6330397f38cd)

The following builds were skipped because they don't evaluate on x86_64-darwin: wayland

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
