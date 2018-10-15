From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver: 5.2.1 -> 5.2.2
Date: Mon, 15 Oct 2018 01:02:05 +0000
Message-ID: <48441.c429679457@nixpkgs.nixlore.dev>
In-Reply-To: <48441@nixpkgs.nixlore.dev>
References: <48441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48441#issuecomment-429679457
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48441&attempt_id=d2f0abf5-4c13-4622-aa69-00be91bcba12)

The following builds were skipped because they don't evaluate on x86_64-darwin: dbeaver

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
