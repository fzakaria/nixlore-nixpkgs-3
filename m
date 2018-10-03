From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thermald: 1.7.2 -> 1.8
Date: Wed, 03 Oct 2018 08:38:39 +0000
Message-ID: <47717.c426556266@nixpkgs.nixlore.dev>
In-Reply-To: <47717@nixpkgs.nixlore.dev>
References: <47717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47717#issuecomment-426556266
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47717&attempt_id=18b538c7-d414-40e8-9815-ed54d924f5d6)

The following builds were skipped because they don't evaluate on aarch64-linux: thermald

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
