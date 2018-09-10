From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtkwm: init at 2.0.9
Date: Mon, 10 Sep 2018 04:01:53 +0000
Message-ID: <46461.c419781042@nixpkgs.nixlore.dev>
In-Reply-To: <46461@nixpkgs.nixlore.dev>
References: <46461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46461#issuecomment-419781042
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46461&attempt_id=35eca701-a1a4-4552-8661-b6b702cf996a)

The following builds were skipped because they don't evaluate on x86_64-darwin: deepin.dtkwm

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
