From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipset: 6.38 -> 7.0
Date: Fri, 09 Nov 2018 22:30:34 +0000
Message-ID: <50078.c437515343@nixpkgs.nixlore.dev>
In-Reply-To: <50078@nixpkgs.nixlore.dev>
References: <50078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50078#issuecomment-437515343
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50078&attempt_id=04ab68d9-1b9f-4992-ac30-569edcd92db6)

The following builds were skipped because they don't evaluate on x86_64-darwin: ipset

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
