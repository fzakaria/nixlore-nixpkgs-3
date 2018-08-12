From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscenegraph: 3.4.0 -> 3.6.2
Date: Sun, 12 Aug 2018 20:34:45 +0000
Message-ID: <44942.c412369922@nixpkgs.nixlore.dev>
In-Reply-To: <44942@nixpkgs.nixlore.dev>
References: <44942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44942#issuecomment-412369922
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44942&attempt_id=886c44f1-56f1-4663-b241-7e8d0a81afc9)

The following builds were skipped because they don't evaluate on x86_64-linux: openmodelica

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
