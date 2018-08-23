From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astrolabe-generator: init at 3.3
Date: Thu, 23 Aug 2018 20:34:37 +0000
Message-ID: <45429.c415562193@nixpkgs.nixlore.dev>
In-Reply-To: <45429@nixpkgs.nixlore.dev>
References: <45429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45429#issuecomment-415562193
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45429&attempt_id=1c3bc08b-79d9-4a6f-80c7-0d0b06b2809c)

The following builds were skipped because they don't evaluate on aarch64-linux: astrolabe-generator

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
