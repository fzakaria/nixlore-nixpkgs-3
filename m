From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corosync: update RDMA support to rdma-core
Date: Sun, 21 Oct 2018 21:28:47 +0000
Message-ID: <48797.c431705625@nixpkgs.nixlore.dev>
In-Reply-To: <48797@nixpkgs.nixlore.dev>
References: <48797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48797#issuecomment-431705625
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48797&attempt_id=a6c9583b-47e9-41a7-9b4d-8f623ce85b5f)

The following builds were skipped because they don't evaluate on x86_64-darwin: corosync

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
