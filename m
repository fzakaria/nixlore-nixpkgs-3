From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdma-core: 19 -> 20
Date: Thu, 20 Sep 2018 12:36:58 +0000
Message-ID: <46969.c423166833@nixpkgs.nixlore.dev>
In-Reply-To: <46969@nixpkgs.nixlore.dev>
References: <46969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46969#issuecomment-423166833
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46969&attempt_id=1aa5c62d-6cfa-4e35-932d-e4dcade0bdb9)

The following builds were skipped because they don't evaluate on aarch64-linux: rdma-core

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
