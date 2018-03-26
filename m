From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-provider-libvirt: init at 0.3
Date: Mon, 26 Mar 2018 15:49:55 +0000
Message-ID: <37852.c376214768@nixpkgs.nixlore.dev>
In-Reply-To: <37852@nixpkgs.nixlore.dev>
References: <37852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37852#issuecomment-376214768
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37852&attempt_id=1997e448-8aed-42a1-80e5-389eb725cc3f)

The following builds were skipped because they don't evaluate on x86_64-darwin: terraform-provider-libvirt

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
