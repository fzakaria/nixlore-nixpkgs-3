From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buttersink: move out of pythonPackages
Date: Thu, 30 Aug 2018 13:25:33 +0000
Message-ID: <45783.c417318222@nixpkgs.nixlore.dev>
In-Reply-To: <45783@nixpkgs.nixlore.dev>
References: <45783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45783#issuecomment-417318222
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45783&attempt_id=91ce2108-e28a-414c-9aeb-99fb3cb197cb)

The following builds were skipped because they don't evaluate on x86_64-darwin: buttersink

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
