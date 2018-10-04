From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes-helm: 2.10.0 -> 2.11.0
Date: Thu, 04 Oct 2018 19:41:27 +0000
Message-ID: <47783.c427144702@nixpkgs.nixlore.dev>
In-Reply-To: <47783@nixpkgs.nixlore.dev>
References: <47783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47783#issuecomment-427144702
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47783&attempt_id=5461a694-d54d-4f36-8739-9914697df54a)

The following builds were skipped because they don't evaluate on aarch64-linux: kubernetes-helm

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
