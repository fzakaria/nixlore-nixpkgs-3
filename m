From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland-protocols: 1.15 -> 1.16
Date: Sun, 19 Aug 2018 20:45:23 +0000
Message-ID: <45123.c414154599@nixpkgs.nixlore.dev>
In-Reply-To: <45123@nixpkgs.nixlore.dev>
References: <45123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45123#issuecomment-414154599
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45123&attempt_id=f095832b-9aab-47d7-87f3-8820d1aeef95)

The following builds were skipped because they don't evaluate on x86_64-darwin: xwayland

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
