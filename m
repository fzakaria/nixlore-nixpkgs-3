From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weston: 3.0.0 -> 4.0.0
Date: Tue, 10 Apr 2018 17:10:25 +0000
Message-ID: <38692.c380177331@nixpkgs.nixlore.dev>
In-Reply-To: <38692@nixpkgs.nixlore.dev>
References: <38692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38692#issuecomment-380177331
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38692&attempt_id=a36c0223-e2a8-4acd-903b-8f92ecdc20a6)

The following builds were skipped because they don't evaluate on x86_64-darwin: weston

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
