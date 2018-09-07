From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lttng-ust: 2.10.1 -> 2.10.2
Date: Fri, 07 Sep 2018 01:06:56 +0000
Message-ID: <46252.c419288456@nixpkgs.nixlore.dev>
In-Reply-To: <46252@nixpkgs.nixlore.dev>
References: <46252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46252#issuecomment-419288456
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46252&attempt_id=a6d6ded2-dadc-461e-8911-c63e7fdfcf5a)

The following builds were skipped because they don't evaluate on x86_64-darwin: lttng-ust

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
