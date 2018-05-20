From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 0ad: 0.0.22 -> 0.0.23
Date: Sun, 20 May 2018 10:39:41 +0000
Message-ID: <40807.c390471960@nixpkgs.nixlore.dev>
In-Reply-To: <40807@nixpkgs.nixlore.dev>
References: <40807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40807#issuecomment-390471960
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40807&attempt_id=aaf7b032-b114-4ce8-982a-47bdb4f267be)

The following builds were skipped because they don't evaluate on x86_64-darwin: zeroad

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
