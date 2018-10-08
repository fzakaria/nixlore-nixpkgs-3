From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensm: 3.3.20 -> 3.3.21
Date: Mon, 08 Oct 2018 19:57:13 +0000
Message-ID: <47732.c427959938@nixpkgs.nixlore.dev>
In-Reply-To: <47732@nixpkgs.nixlore.dev>
References: <47732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47732#issuecomment-427959938
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47732&attempt_id=e5439033-5f4f-4341-98f1-1f1fe68d498f)

The following builds were skipped because they don't evaluate on aarch64-linux: opensm

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
