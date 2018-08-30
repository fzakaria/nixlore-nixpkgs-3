From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerdns: 4.1.3 -> 4.1.4
Date: Thu, 30 Aug 2018 19:54:59 +0000
Message-ID: <45805.c417447081@nixpkgs.nixlore.dev>
In-Reply-To: <45805@nixpkgs.nixlore.dev>
References: <45805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45805#issuecomment-417447081
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45805&attempt_id=e2e8991f-7c59-4390-97b6-a5ceee0192b3)

The following builds were skipped because they don't evaluate on x86_64-darwin: powerdns

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
