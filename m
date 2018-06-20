From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brial: 1.2.3 -> 1.2.4
Date: Wed, 20 Jun 2018 00:15:22 +0000
Message-ID: <42286.c398584622@nixpkgs.nixlore.dev>
In-Reply-To: <42286@nixpkgs.nixlore.dev>
References: <42286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42286#issuecomment-398584622
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42286&attempt_id=12751b84-8ce7-4d20-9f45-29ddb15993e1)

The following builds were skipped because they don't evaluate on x86_64-darwin: brial

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
