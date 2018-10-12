From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reattach-to-user-namespace: 2.6 -> 2.7
Date: Fri, 12 Oct 2018 19:27:40 +0000
Message-ID: <48283.c429436166@nixpkgs.nixlore.dev>
In-Reply-To: <48283@nixpkgs.nixlore.dev>
References: <48283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48283#issuecomment-429436166
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48283&attempt_id=ad8caec0-d99f-4589-bb91-685d4e1d4a83)

The following builds were skipped because they don't evaluate on aarch64-linux: reattach-to-user-namespace

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
