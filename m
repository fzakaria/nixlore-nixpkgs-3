From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaws: 2.0.4 -> 2.0.5
Date: Fri, 13 Apr 2018 05:29:21 +0000
Message-ID: <38888.c381027975@nixpkgs.nixlore.dev>
In-Reply-To: <38888@nixpkgs.nixlore.dev>
References: <38888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38888#issuecomment-381027975
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38888&attempt_id=8f2f9fef-d932-4e48-9f6f-774e07367dff)

The following builds were skipped because they don't evaluate on x86_64-darwin: yaws

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
