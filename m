From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzflag: 2.4.14 -> 2.4.16
Date: Thu, 04 Oct 2018 06:26:36 +0000
Message-ID: <47852.c426899833@nixpkgs.nixlore.dev>
In-Reply-To: <47852@nixpkgs.nixlore.dev>
References: <47852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47852#issuecomment-426899833
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47852&attempt_id=03b86c41-bd29-4701-abf5-e0c0363e8521)

The following builds were skipped because they don't evaluate on x86_64-darwin: bzflag

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
