From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neopg: Init at 0.0.4
Date: Fri, 23 Mar 2018 18:51:00 +0000
Message-ID: <37700.c375765541@nixpkgs.nixlore.dev>
In-Reply-To: <37700@nixpkgs.nixlore.dev>
References: <37700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37700#issuecomment-375765541
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37700&attempt_id=43ea7a67-0c90-419f-93db-569ee8648b42)

The following builds were skipped because they don't evaluate on x86_64-darwin: neopg

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
