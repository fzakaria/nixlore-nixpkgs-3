From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdma-core: 17 -> 17.1
Date: Wed, 21 Mar 2018 09:44:51 +0000
Message-ID: <37545.c374881183@nixpkgs.nixlore.dev>
In-Reply-To: <37545@nixpkgs.nixlore.dev>
References: <37545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37545#issuecomment-374881183
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37545&attempt_id=429ee70a-7e44-4917-af99-ba8fce723412)

The following builds were skipped because they don't evaluate on x86_64-darwin: rdma-core

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
