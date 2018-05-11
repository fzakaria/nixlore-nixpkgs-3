From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sfml: 2.4.2 -> 2.5.0
Date: Fri, 11 May 2018 07:39:37 +0000
Message-ID: <40324.c388286757@nixpkgs.nixlore.dev>
In-Reply-To: <40324@nixpkgs.nixlore.dev>
References: <40324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40324#issuecomment-388286757
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40324&attempt_id=85848d43-d4cc-4309-998c-a14b6c100358)

The following builds were skipped because they don't evaluate on x86_64-darwin: sfml

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
