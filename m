From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bubblewrap: 0.2.1 -> 0.3.0
Date: Fri, 13 Jul 2018 12:47:10 +0000
Message-ID: <43480.c404823359@nixpkgs.nixlore.dev>
In-Reply-To: <43480@nixpkgs.nixlore.dev>
References: <43480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43480#issuecomment-404823359
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43480&attempt_id=779f4f80-6b55-4672-be75-7e15bff22f23)

The following builds were skipped because they don't evaluate on x86_64-darwin: bubblewrap

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
