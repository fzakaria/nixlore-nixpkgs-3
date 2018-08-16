From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtlyst: 1.1.0 -> 1.2.0
Date: Thu, 16 Aug 2018 18:02:30 +0000
Message-ID: <45121.c413633622@nixpkgs.nixlore.dev>
In-Reply-To: <45121@nixpkgs.nixlore.dev>
References: <45121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45121#issuecomment-413633622
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45121&attempt_id=801d7086-bae0-4a11-83b4-97deacbe14df)

The following builds were skipped because they don't evaluate on x86_64-darwin: virtlyst

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
