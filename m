From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nauty: 26r7 -> 26r10
Date: Thu, 17 May 2018 11:09:24 +0000
Message-ID: <40655.c389830218@nixpkgs.nixlore.dev>
In-Reply-To: <40655@nixpkgs.nixlore.dev>
References: <40655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40655#issuecomment-389830218
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40655&attempt_id=df57c26a-7dd1-48b2-b510-a3f7b2f99c79)

The following builds were skipped because they don't evaluate on x86_64-darwin: nauty

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
