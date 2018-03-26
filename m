From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supercollider: 3.9.1 -> 3.9.2
Date: Mon, 26 Mar 2018 05:39:29 +0000
Message-ID: <37844.c376051932@nixpkgs.nixlore.dev>
In-Reply-To: <37844@nixpkgs.nixlore.dev>
References: <37844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37844#issuecomment-376051932
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37844&attempt_id=6bfb0ba3-8939-488d-88c2-8661a8dff336)

The following builds were skipped because they don't evaluate on x86_64-darwin: supercollider

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
