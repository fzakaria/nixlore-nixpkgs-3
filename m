From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminology: 1.1.1 -> 1.2.0
Date: Thu, 03 May 2018 14:05:19 +0000
Message-ID: <39898.c386307126@nixpkgs.nixlore.dev>
In-Reply-To: <39898@nixpkgs.nixlore.dev>
References: <39898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39898#issuecomment-386307126
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39898&attempt_id=fb02129a-6f5e-4f89-b4f8-f6b9114d48b3)

The following builds were skipped because they don't evaluate on x86_64-darwin: enlightenment.terminology

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
