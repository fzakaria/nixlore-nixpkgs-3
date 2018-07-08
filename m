From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-system-monitor: 1.20.1 -> 1.21.0
Date: Sun, 08 Jul 2018 06:28:06 +0000
Message-ID: <43187.c403265797@nixpkgs.nixlore.dev>
In-Reply-To: <43187@nixpkgs.nixlore.dev>
References: <43187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43187#issuecomment-403265797
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43187&attempt_id=34f415f5-9d9d-4e83-8cd0-f3126beed6cb)

The following builds were skipped because they don't evaluate on x86_64-darwin: mate.mate-system-monitor

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
