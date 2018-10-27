From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vlc: shrink runtime closure size by removing CONFIGURE_LINE
Date: Sat, 27 Oct 2018 22:54:53 +0000
Message-ID: <49315.c433661904@nixpkgs.nixlore.dev>
In-Reply-To: <49315@nixpkgs.nixlore.dev>
References: <49315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49315#issuecomment-433661904
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49315&attempt_id=d9c9dcc4-6cb3-4df9-83d2-72e80bd2e411)

The following builds were skipped because they don't evaluate on x86_64-darwin: vlc

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
