From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: 1.14.0 -> 1.15.0
Date: Tue, 10 Apr 2018 20:03:48 +0000
Message-ID: <38691.c380229037@nixpkgs.nixlore.dev>
In-Reply-To: <38691@nixpkgs.nixlore.dev>
References: <38691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38691#issuecomment-380229037
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38691&attempt_id=1eddb9fd-06c3-4b6a-821b-963c6f745ae6)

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
