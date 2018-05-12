From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] virtualbox: 5.2.10 -> 5.2.12
Date: Sat, 12 May 2018 12:32:57 +0000
Message-ID: <40313.c388552111@nixpkgs.nixlore.dev>
In-Reply-To: <40313@nixpkgs.nixlore.dev>
References: <40313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40313#issuecomment-388552111
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40313&attempt_id=c2c70a0d-b92a-4182-9ecf-8aae194d64f3)

The following builds were skipped because they don't evaluate on x86_64-darwin: virtualbox

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
