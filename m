From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wxmac: 3.0.2 -> 3.0.4 (darwin)
Date: Wed, 24 Oct 2018 23:40:21 +0000
Message-ID: <49081.c432864260@nixpkgs.nixlore.dev>
In-Reply-To: <49081@nixpkgs.nixlore.dev>
References: <49081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49081#issuecomment-432864260
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49081&attempt_id=06ec2f7f-8aa5-4d23-a39a-1b8cf6271a58)

The following builds were skipped because they don't evaluate on x86_64-linux: wxmac

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
