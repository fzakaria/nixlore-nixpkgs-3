From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 5.1.4 -> 5.2.0, replace hard coded version
Date: Wed, 27 Jun 2018 14:12:13 +0000
Message-ID: <42653.c400686110@nixpkgs.nixlore.dev>
In-Reply-To: <42653@nixpkgs.nixlore.dev>
References: <42653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42653#issuecomment-400686110
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42653&attempt_id=4e53a4db-199a-421a-832b-3c0d02c6bf35)

The following builds were skipped because they don't evaluate on x86_64-darwin: grafana

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
