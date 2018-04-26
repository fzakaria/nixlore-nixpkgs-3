From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jruby: 9.1.16.0 -> 9.1.17.0
Date: Thu, 26 Apr 2018 11:17:48 +0000
Message-ID: <39540.c384603687@nixpkgs.nixlore.dev>
In-Reply-To: <39540@nixpkgs.nixlore.dev>
References: <39540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39540#issuecomment-384603687
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39540&attempt_id=aecee918-8885-4132-b444-b02bee5c4ea5)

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
