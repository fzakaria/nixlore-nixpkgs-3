From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntp: fix a missed syscall in seccomp
Date: Mon, 11 Jun 2018 11:02:20 +0000
Message-ID: <41831.c396205287@nixpkgs.nixlore.dev>
In-Reply-To: <41831@nixpkgs.nixlore.dev>
References: <41831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41831#issuecomment-396205287
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41831&attempt_id=ca8a7c47-8a8b-4c6e-96fe-16728e10e95e)

The following builds were skipped because they don't evaluate on x86_64-darwin: ntp

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
