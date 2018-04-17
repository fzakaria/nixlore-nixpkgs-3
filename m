From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplenote: 1.0.6 -> 1.1.3
Date: Tue, 17 Apr 2018 13:08:55 +0000
Message-ID: <39067.c381986075@nixpkgs.nixlore.dev>
In-Reply-To: <39067@nixpkgs.nixlore.dev>
References: <39067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39067#issuecomment-381986075
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39067&attempt_id=77aa5f81-4440-4c61-b277-7157059cc293)

The following builds were skipped because they don't evaluate on x86_64-darwin: simplenote

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
