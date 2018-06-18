From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WoeUSB: 3.1.5 -> 3.2.1
Date: Mon, 18 Jun 2018 15:30:17 +0000
Message-ID: <42158.c398095099@nixpkgs.nixlore.dev>
In-Reply-To: <42158@nixpkgs.nixlore.dev>
References: <42158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42158#issuecomment-398095099
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42158&attempt_id=c6873041-c264-4c4f-ac1a-3dd39b4e91eb)

The following builds were skipped because they don't evaluate on x86_64-darwin: woeusb

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
