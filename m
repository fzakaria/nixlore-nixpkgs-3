From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: 27.9.0 -> 27.9.1
Date: Fri, 11 May 2018 10:54:43 +0000
Message-ID: <40332.c388331236@nixpkgs.nixlore.dev>
In-Reply-To: <40332@nixpkgs.nixlore.dev>
References: <40332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40332#issuecomment-388331236
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40332&attempt_id=d6e72f8e-44a7-4f73-9bb6-a884b2037a6f)

The following builds were skipped because they don't evaluate on x86_64-darwin: palemoon

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
