From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cherrytree: 0.38.4 -> 0.38.5
Date: Sun, 08 Jul 2018 10:33:19 +0000
Message-ID: <43210.c403278260@nixpkgs.nixlore.dev>
In-Reply-To: <43210@nixpkgs.nixlore.dev>
References: <43210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43210#issuecomment-403278260
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43210&attempt_id=75bec392-493a-4590-9b73-cb9f9c7d5715)

The following builds were skipped because they don't evaluate on x86_64-darwin: cherrytree

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
