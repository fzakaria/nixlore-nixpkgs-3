From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-clipboard: init at 1.0.0
Date: Tue, 13 Nov 2018 15:11:14 +0000
Message-ID: <50314.c438300536@nixpkgs.nixlore.dev>
In-Reply-To: <50314@nixpkgs.nixlore.dev>
References: <50314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50314#issuecomment-438300536
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50314&attempt_id=78823c90-eec4-48fd-a8f9-ae3b6feb94f1)

The following builds were skipped because they don't evaluate on x86_64-darwin: wl-clipboard

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
