From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containerd: 1.1.1 -> 1.1.2
Date: Fri, 17 Aug 2018 11:17:48 +0000
Message-ID: <45241.c413834750@nixpkgs.nixlore.dev>
In-Reply-To: <45241@nixpkgs.nixlore.dev>
References: <45241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45241#issuecomment-413834750
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45241&attempt_id=74bac74a-a32b-4d85-a39d-dd98d9b9a969)

The following builds were skipped because they don't evaluate on x86_64-darwin: containerd

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
