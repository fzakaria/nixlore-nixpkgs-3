From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librealsense: 2.15.0 -> 2.16.1
Date: Sun, 14 Oct 2018 14:30:44 +0000
Message-ID: <48411.c429631090@nixpkgs.nixlore.dev>
In-Reply-To: <48411@nixpkgs.nixlore.dev>
References: <48411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48411#issuecomment-429631090
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48411&attempt_id=aa5c2ecd-92f0-4e03-a678-7875adfeffe9)

The following builds were skipped because they don't evaluate on aarch64-linux: librealsense

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
