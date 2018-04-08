From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containerd: 1.0.2 -> 1.0.3
Date: Sun, 08 Apr 2018 00:41:45 +0000
Message-ID: <38580.c379509620@nixpkgs.nixlore.dev>
In-Reply-To: <38580@nixpkgs.nixlore.dev>
References: <38580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38580#issuecomment-379509620
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38580&attempt_id=5d81f76f-7444-4bf3-9425-a6deb3a3c03c)

The following builds were skipped because they don't evaluate on x86_64-darwin: containerd

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
