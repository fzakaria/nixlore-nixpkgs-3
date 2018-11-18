From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] synthv1: 0.9.2 -> 0.9.3
Date: Sun, 18 Nov 2018 08:01:38 +0000
Message-ID: <50553.c439674760@nixpkgs.nixlore.dev>
In-Reply-To: <50553@nixpkgs.nixlore.dev>
References: <50553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50553#issuecomment-439674760
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50553&attempt_id=b4974766-637f-499a-98ae-2241fe91d19a)

The following builds were skipped because they don't evaluate on x86_64-darwin: synthv1

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
