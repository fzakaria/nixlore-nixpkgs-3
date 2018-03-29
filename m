From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediainfo-gui: 17.12 -> 18.03.1
Date: Thu, 29 Mar 2018 21:42:27 +0000
Message-ID: <38074.c377381483@nixpkgs.nixlore.dev>
In-Reply-To: <38074@nixpkgs.nixlore.dev>
References: <38074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38074#issuecomment-377381483
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38074&attempt_id=354a4b42-3e53-474d-a12c-0c5dd171b33e)

The following builds were skipped because they don't evaluate on x86_64-darwin: mediainfo-gui

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
