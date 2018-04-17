From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ethtool: 4.15 -> 4.16
Date: Tue, 17 Apr 2018 13:09:36 +0000
Message-ID: <39052.c381986284@nixpkgs.nixlore.dev>
In-Reply-To: <39052@nixpkgs.nixlore.dev>
References: <39052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39052#issuecomment-381986284
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39052&attempt_id=32f04ed8-59a5-48e9-8de8-ad429aeeacfb)

The following builds were skipped because they don't evaluate on x86_64-darwin: ethtool

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
