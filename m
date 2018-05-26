From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jruby: 9.1.17.0 -> 9.2.0.0
Date: Sat, 26 May 2018 21:27:29 +0000
Message-ID: <41115.c392289152@nixpkgs.nixlore.dev>
In-Reply-To: <41115@nixpkgs.nixlore.dev>
References: <41115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41115#issuecomment-392289152
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41115&attempt_id=00bdfb02-3c21-420d-9435-8a24460d00e5)

The following builds were skipped because they don't evaluate on aarch64-linux: jruby

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
