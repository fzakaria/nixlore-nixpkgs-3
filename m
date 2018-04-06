From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxc: 2.1.1 -> 3.0.0
Date: Fri, 06 Apr 2018 19:15:17 +0000
Message-ID: <38524.c379350650@nixpkgs.nixlore.dev>
In-Reply-To: <38524@nixpkgs.nixlore.dev>
References: <38524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38524#issuecomment-379350650
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38524&attempt_id=7fccb521-b7d8-4245-85f6-6ad0f857c9b3)

The following builds were skipped because they don't evaluate on x86_64-darwin: lxc

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
