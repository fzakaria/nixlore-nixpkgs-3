From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kid3: 3.6.1 -> 3.6.2
Date: Thu, 30 Aug 2018 22:56:37 +0000
Message-ID: <45826.c417493772@nixpkgs.nixlore.dev>
In-Reply-To: <45826@nixpkgs.nixlore.dev>
References: <45826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45826#issuecomment-417493772
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45826&attempt_id=d368eb6e-3251-4458-a43f-120a2ab216e1)

The following builds were skipped because they don't evaluate on x86_64-darwin: kid3

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
