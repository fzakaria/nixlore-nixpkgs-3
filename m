From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtkcore: init at 2.0.9
Date: Fri, 31 Aug 2018 22:04:17 +0000
Message-ID: <45887.c417800652@nixpkgs.nixlore.dev>
In-Reply-To: <45887@nixpkgs.nixlore.dev>
References: <45887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45887#issuecomment-417800652
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45887&attempt_id=85efb443-d366-43a5-abab-7445d10133ee)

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
