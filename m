From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcp: 4.3.6-P1 -> 4.4.1
Date: Sun, 08 Apr 2018 02:30:19 +0000
Message-ID: <38588.c379514264@nixpkgs.nixlore.dev>
In-Reply-To: <38588@nixpkgs.nixlore.dev>
References: <38588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38588#issuecomment-379514264
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38588&attempt_id=e6d9cf2f-865f-4da2-b15e-45abd54b16ef)

The following builds were skipped because they don't evaluate on x86_64-darwin: dhcp

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
