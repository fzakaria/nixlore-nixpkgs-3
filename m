From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudatoolkit, cudnn: many updates
Date: Wed, 31 Oct 2018 09:56:21 +0000
Message-ID: <49476.c434626787@nixpkgs.nixlore.dev>
In-Reply-To: <49476@nixpkgs.nixlore.dev>
References: <49476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49476#issuecomment-434626787
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49476&attempt_id=c2343855-c006-487d-8c33-e99f376cda61)

The following builds were skipped because they don't evaluate on aarch64-linux: cudatoolkit, cudnn

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
