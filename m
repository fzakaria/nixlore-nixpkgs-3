From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vulkan: 1.1.77.0 -> 1.1.82.1
Date: Sun, 02 Sep 2018 01:18:19 +0000
Message-ID: <45195.c417898157@nixpkgs.nixlore.dev>
In-Reply-To: <45195@nixpkgs.nixlore.dev>
References: <45195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45195#issuecomment-417898157
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45195&attempt_id=df72633f-db7e-4097-97d6-83c94d58e782)

The following builds were skipped because they don't evaluate on x86_64-darwin: vulkan-loader, vulkan-validation-layers, glslang-git, spirv-tools, vulkan-headers

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
