From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] win-virtio: 0.1.105-1 -> 0.1.141-1
Date: Mon, 17 Sep 2018 14:04:11 +0000
Message-ID: <46783.c422029791@nixpkgs.nixlore.dev>
In-Reply-To: <46783@nixpkgs.nixlore.dev>
References: <46783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46783#issuecomment-422029791
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46783&attempt_id=25cc6b6b-7318-4213-8641-8bcaa71bf9c6)

The following builds were skipped because they don't evaluate on x86_64-darwin: win-spice

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
