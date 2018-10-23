From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdma-core: 20 -> 20.1
Date: Tue, 23 Oct 2018 20:37:08 +0000
Message-ID: <48915.c432410091@nixpkgs.nixlore.dev>
In-Reply-To: <48915@nixpkgs.nixlore.dev>
References: <48915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48915#issuecomment-432410091
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48915&attempt_id=ef7a4b15-53fb-4434-ac39-55aac6bbdc41)

The following builds were skipped because they don't evaluate on x86_64-darwin: rdma-core

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
