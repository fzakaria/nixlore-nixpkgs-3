From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzdoom: 3.3.0 -> 3.3.2
Date: Fri, 20 Apr 2018 12:33:14 +0000
Message-ID: <39237.c383081350@nixpkgs.nixlore.dev>
In-Reply-To: <39237@nixpkgs.nixlore.dev>
References: <39237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39237#issuecomment-383081350
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39237&attempt_id=94b68eee-a10b-40e9-860a-1ae470d717d5)

The following builds were skipped because they don't evaluate on x86_64-darwin: gzdoom

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
