From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alarm-clock-applet: fix build
Date: Fri, 10 Aug 2018 13:30:33 +0000
Message-ID: <44872.c412082655@nixpkgs.nixlore.dev>
In-Reply-To: <44872@nixpkgs.nixlore.dev>
References: <44872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44872#issuecomment-412082655
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44872&attempt_id=69db8aab-88e5-4f57-bc51-47cd0fa7ee2b)

The following builds were skipped because they don't evaluate on x86_64-darwin: alarm-clock-applet

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
