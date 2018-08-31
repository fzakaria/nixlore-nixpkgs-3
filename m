From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catfish: 1.4.4 -> 1.4.6
Date: Fri, 31 Aug 2018 14:09:45 +0000
Message-ID: <45860.c417676132@nixpkgs.nixlore.dev>
In-Reply-To: <45860@nixpkgs.nixlore.dev>
References: <45860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45860#issuecomment-417676132
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45860&attempt_id=ee2321bd-7d0c-4f2f-9735-55e8b41c9498)

The following builds were skipped because they don't evaluate on x86_64-darwin: catfish

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
