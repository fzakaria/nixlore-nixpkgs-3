From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xbps: 0.52 -> 0.53, update repo owner name (voidlinux -> void-linux)
Date: Sat, 20 Oct 2018 03:34:48 +0000
Message-ID: <48735.c431545066@nixpkgs.nixlore.dev>
In-Reply-To: <48735@nixpkgs.nixlore.dev>
References: <48735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48735#issuecomment-431545066
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48735&attempt_id=02538d8b-4e24-447c-958b-7e4cf5dfa6a5)

The following builds were skipped because they don't evaluate on x86_64-darwin: xbps

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
