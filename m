From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pbpst: init at unstable-2018-01-11
Date: Tue, 30 Oct 2018 16:26:57 +0000
Message-ID: <49459.c434371764@nixpkgs.nixlore.dev>
In-Reply-To: <49459@nixpkgs.nixlore.dev>
References: <49459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49459#issuecomment-434371764
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49459&attempt_id=249d9e67-fd1f-43b9-afe0-88d9bd46832d)

The following builds were skipped because they don't evaluate on x86_64-darwin: pbpst

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
