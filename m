From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtkcore: init at 2.0.9
Date: Fri, 31 Aug 2018 22:23:32 +0000
Message-ID: <45887.c417804252@nixpkgs.nixlore.dev>
In-Reply-To: <45887@nixpkgs.nixlore.dev>
References: <45887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45887#issuecomment-417804252
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45887&attempt_id=7d57de04-331a-4e4b-9b38-e24dd8e2da1f)

The following builds were skipped because they don't evaluate on x86_64-darwin: deepin.dtkcore

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
