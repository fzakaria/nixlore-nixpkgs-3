From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook 0.1.5 -> 0.1.7
Date: Wed, 16 May 2018 13:04:13 +0000
Message-ID: <40580.c389510809@nixpkgs.nixlore.dev>
In-Reply-To: <40580@nixpkgs.nixlore.dev>
References: <40580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40580#issuecomment-389510809
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40580&attempt_id=9f43e739-f450-48b4-906f-863628e4f73c)

The following builds were skipped because they don't evaluate on x86_64-darwin: mdbook

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
