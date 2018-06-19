From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-control-center: 1.20.2 -> 1.20.3
Date: Tue, 19 Jun 2018 12:08:07 +0000
Message-ID: <42226.c398375955@nixpkgs.nixlore.dev>
In-Reply-To: <42226@nixpkgs.nixlore.dev>
References: <42226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42226#issuecomment-398375955
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42226&attempt_id=ceb9b45d-135a-4fa6-ad60-6357ef8dc14c)

The following builds were skipped because they don't evaluate on x86_64-darwin: mate.mate-control-center

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
